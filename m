Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A205E606A32E
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:09:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=rXH/L3mf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B56C01134CD;
	Fri, 18 Dec 2026 09:08:56 +0000 (UTC)
Received: from mail-4321.protonmail.ch (mail-4321.protonmail.ch [185.70.43.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5816510E05D
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 03:07:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1797563177; x=1797822377;
 bh=HrO17wQXdEcUYWMD/Miga4wvqqFZOGD3sLrMsIN2K0o=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=rXH/L3mfvgc58BVvC/OkE8HyENkJmFxwOySqP6o47i0Bt/qQWROdaw45PuqlnUSy1
 JsUxqzk9O5xaXcPqPa5JwN+yniU3+g2ruK1Up3hOcH7UeKUS31N/d78eA/4pTaFcMu
 Nh50S1aTMJL4h2QwkhMOaXJrj+1flVk0COEyuJ07oJilIWxslwUZo6hvqdJP0Se3qX
 SZ6y1u45DWhsIMVOsWxcNYZZJcjDZNDQe0MSmZcKQPR8+p4QoF/vURmsRPeJSOH9Xk
 pbW4VoDMJvdV1BTjUYaplQci0Re2+qPyQE7Yl+UAChGCXz6KGuKqd4vARfFteQo30i
 ZWJ9L+lVVnQCw==
Date: Fri, 18 Dec 2026 03:06:12 +0000
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>
From: Justin Frodsham <justin.frodsham@protonmail.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>
Subject: [PATCH] drm/amd/display: Don't overwrite verified link caps on forced
 connectors
Message-ID: <pkBzET-qrRbN4kl0_fXQtywarwnvAPE4HNq-mbWF5cBJx6mMlzGJyhEiZcujLGmu1YzwcXVi6-nz17spmz1vRJSRbXniiki4nvQUX7lnxi0=@protonmail.com>
Feedback-ID: 8934744:user:proton
X-Pm-Message-ID: b9e0e7ca6bad0736d778abfc80bf8690e43767d2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Fri, 18 Dec 2026 09:08:53 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[Why]
A connector forced on with drm.edid_firmware and video=3D<conn>:...e has
handle_edid_mgmt() seed verified_link_cap with a 4 lane HBR2 placeholder
on the first mode_valid call. This runs after the boot-time
dc_link_detect() and replaces the link caps that detection verified.
On a USB-C DP alt mode link limited to 2 lanes, the first modeset then
trains at 4 lanes HBR2, fails four times with CR fail on lanes 2/3, and
the display stays black until a re-detect (for example a KVM flip).

[How]
Seed the placeholder only when no sink has been detected, i.e.
link->type =3D=3D dc_connection_none, which is what detection and
amdgpu_dm_emulated_link_detect() leave for an absent sink. Headless
forced connectors keep the placeholder, and a detected link keeps its
verified caps. A later real detection (HPD when the sink returns)
re-verifies the caps through verify_link_capability().

Signed-off-by: Justin Frodsham <justin.frodsham@protonmail.com>

---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c b/=
drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
index e50c1bc0c..fc5a69ece 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
@@ -2167,7 +2167,8 @@ STATIC_IFN_KUNIT void handle_edid_mgmt(struct amdgpu_=
dm_connector *aconnector)
 =09 * In case of headless boot with force on for DP managed connector
 =09 * Those settings have to be !=3D 0 to get initial modeset
 =09 */
-=09if (link->connector_signal =3D=3D SIGNAL_TYPE_DISPLAY_PORT) {
+=09if (link->connector_signal =3D=3D SIGNAL_TYPE_DISPLAY_PORT &&
+=09    link->type =3D=3D dc_connection_none) {
 =09=09link->verified_link_cap.lane_count =3D LANE_COUNT_FOUR;
 =09=09link->verified_link_cap.link_rate =3D LINK_RATE_HIGH2;
 =09}

