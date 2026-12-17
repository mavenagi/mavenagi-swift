import Foundation

public final class ScimProvisioningClient: Sendable {
    private let httpClient: HTTPClient

    init(config: ClientConfig) {
        self.httpClient = HTTPClient(config: config)
    }

    /// Get the organization's SCIM provisioning. The response includes the SCIM endpoint, its connection if
    /// one is set up, and which directory groups give which role. It also includes the email domains the
    /// organization's SSO verified.
    /// 
    /// <Note>**Required permission:** `edit:members`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func get(requestOptions: RequestOptions? = nil) async throws -> ScimProvisioning {
        return try await httpClient.performRequest(
            method: .get,
            path: "/v1/scim-provisioning",
            requestOptions: requestOptions,
            responseType: ScimProvisioning.self
        )
    }

    /// Set up the organization's SCIM connection. The response holds its token, which is not returned again:
    /// give it to the identity provider now. The token lasts a year; replace it before then with
    /// `rotateToken`.
    /// 
    /// Answers 409 when the organization already has a connection, while an earlier one is still being turned off,
    /// or until the organization's SSO has verified a domain.
    /// 
    /// <Note>**Required permission:** `edit:members`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func create(requestOptions: RequestOptions? = nil) async throws -> ScimProvisioningCredentials {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/scim-provisioning",
            requestOptions: requestOptions,
            responseType: ScimProvisioningCredentials.self
        )
    }

    /// Issue a new token for the organization's SCIM connection. Every earlier token stops working at once,
    /// so the identity provider must be given the new one. The new token lasts a year.
    /// 
    /// Answers 404 when the organization has no connection, and 409 while its connection is still being turned
    /// off.
    /// 
    /// <Note>**Required permission:** `edit:members`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func rotateToken(requestOptions: RequestOptions? = nil) async throws -> ScimProvisioningCredentials {
        return try await httpClient.performRequest(
            method: .post,
            path: "/v1/scim-provisioning/token",
            requestOptions: requestOptions,
            responseType: ScimProvisioningCredentials.self
        )
    }

    /// Turn off the organization's SCIM provisioning. Removals from the directory that have not been applied
    /// yet are applied first. Then the identity provider's token stops working, and members it provisioned stay,
    /// with the roles they have, and are managed through `members` from then on. A person it assigned who has not
    /// signed in yet does not join, and role changes not yet applied are dropped. Everyone the directory
    /// provisioned is signed out, you too if it provisioned you. The group roles are kept, and apply again if
    /// SCIM provisioning is set up again.
    /// 
    /// Answers 409 when some removals from the directory cannot be applied yet, such as one held for the
    /// organization's last `OWNER` or `ADMIN`; SCIM provisioning stays on. Try again shortly, or once someone
    /// else is an `OWNER` or `ADMIN`. Answers 503 while turning off is still finishing; call again to carry it on.
    /// Answers 404 when the organization has no connection.
    /// 
    /// <Note>**Required permission:** `edit:members`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func delete(requestOptions: RequestOptions? = nil) async throws -> Void {
        return try await httpClient.performRequest(
            method: .delete,
            path: "/v1/scim-provisioning",
            requestOptions: requestOptions
        )
    }

    /// Replace which directory groups give which role. A group is named by its display name in the directory,
    /// compared without regard to case, so the mapping follows the name, not the group: renaming a group in the
    /// directory takes its role away, and a group renamed to a mapped name gets that role. Every provisioned
    /// member's role follows shortly after; a member in no mapped group becomes `READER`.
    /// 
    /// `groupRoles` holds every mapping, at most 100. A group may appear once, ignoring case. `groupName` is
    /// trimmed and must be 1 to 256 characters. Answers 400 otherwise.
    /// 
    /// <Note>**Required permission:** `edit:members`</Note>
    ///
    /// - Parameter requestOptions: Additional options for configuring the request, such as custom headers or timeout settings.
    public func setGroupRoles(request: ScimGroupRoles, requestOptions: RequestOptions? = nil) async throws -> ScimGroupRoles {
        return try await httpClient.performRequest(
            method: .put,
            path: "/v1/scim-provisioning/group-roles",
            body: request,
            requestOptions: requestOptions,
            responseType: ScimGroupRoles.self
        )
    }
}