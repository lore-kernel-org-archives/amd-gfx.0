Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16480606A31A
	for <amd-gfx@archiver.kernel.org>; Thu, 10 Dec 2026 06:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=K1IpIacK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A40D310E5DC;
	Thu, 10 Dec 2026 06:32:37 +0000 (UTC)
Received: from mail-244103.protonmail.ch (mail-244103.protonmail.ch
 [109.224.244.103])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2D0A810E5DC
 for <amd-gfx@lists.freedesktop.org>; Thu, 10 Dec 2026 06:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1796884344; x=1797143544;
 bh=0tzTIc1ErWmVpDFFYJGoSQlU6zWWHt7PzCKUfHmJQhc=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=K1IpIacK4gRDXVjT9cZyHTEGQ5+W1j31DTJtUuKOqxiB4FMtfoi2kmr7wwq6AGDxf
 FRZo/o5kqdy+22chnPCvyZXpnefNgKQ6uYeMpN0v658Gh7Bzfu+g3ckC5i05Pl0VhO
 HLZHddkx6wUc7JCdV/GH1/dFqBvRWcDlkdw1KanoA2sP7YwDbZI9GOOT2gbB0gRMlH
 tKHDLMTHwAuEBhP5x3YIOd84KRFbHJ2kbPIFr7KePWubmG+h+k+MExTxtWWLmqkcps
 cX2avTTp8G3/sz7G6ui1HTx70z4I2ixmDUaQWEfTccTdgMlsAFll7JtUM7YncWulHa
 5hQQE+plCS7Yg==
Date: Thu, 10 Dec 2026 06:32:19 +0000
To: YuBiao Wang <YuBiao.Wang@amd.com>
From: Luna KYT <luna.kyt@proton.me>
Cc: amd-gfx@lists.freedesktop.org, Emily.Deng@amd.com, Lijo.Lazar@amd.com,
 Christian.Koenig@amd.com, Victor.Skvortsov@amd.com
Subject: Re: [PATCH v3] drm/amdgpu: Read nv mailbox payload before acking the
 host
Message-ID: <WjoJLvMUyACA5zmLpigiT9oMh29RTTBTJOG90mTXps2FjF6X9QY7qdCePtYC7a_-EYvlv0myuqi7ZqEHAnu16xgUc17xWXjs0cmR5nw99uo=@proton.me>
In-Reply-To: <20261209063002.3255021-1-YuBiao.Wang@amd.com>
References: <20261203052517.1737243-1-YuBiao.Wang@amd.com>
 <20261209063002.3255021-1-YuBiao.Wang@amd.com>
Feedback-ID: 240246527:user:proton
X-Pm-Message-ID: cdef2c6e30304090e04bdd49e4b9c8b945c36625
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wednesday, December 9th, 2026 at 2:30 PM, YuBiao Wang <YuBiao.Wang@amd.c=
om> wrote:

> The VF accepts a host message as soon as RCV_DW0 matches, without
> checking RCV_MSG_VALID, and reads DW1-DW3 only after acking, by which
> time the host may have cleared the buffer, so multi-dword replies such
> as the CRIT_REGION_V3 size can be read as 0. Wait for RCV_MSG_VALID and
> snapshot DW0-DW3 before sending the ack.
>=20
> Signed-off-by: YuBiao Wang <YuBiao.Wang@amd.com>
> ---
> v3: drop the dw1/dw2 locals in the PTL path
> v2: add NV_MAILBOX_RCV_MSG_VALID define for the RCV_MSG_VALID bit (Lijo, =
Emily)

Looks good to me.
Reviewed-by: Luna Kyt <luna.kyt@proton.me>

>  drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c | 51 +++++++++++++++------------
>  drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h |  1 +
>  2 files changed, 29 insertions(+), 23 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c b/drivers/gpu/drm/amd/=
amdgpu/mxgpu_nv.c
> index f6e99b07c074..9aff187acad3 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
> @@ -59,11 +59,14 @@ static enum idh_event xgpu_nv_mailbox_peek_msg(struct=
 amdgpu_device *adev)
>=20
>=20
>  static int xgpu_nv_mailbox_rcv_msg(struct amdgpu_device *adev,
> -=09=09=09=09   enum idh_event event)
> +=09=09=09=09   enum idh_event event, u32 *msg)
>  {
>  =09int r =3D 0;
>  =09u32 reg;
>=20
> +=09if (!(RREG8(NV_MAIBOX_CONTROL_RCV_OFFSET_BYTE) & NV_MAILBOX_RCV_MSG_V=
ALID))
> +=09=09return -ENOENT;
> +
>  =09reg =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW0);
>  =09if (reg =3D=3D IDH_FAIL)
>  =09=09r =3D -EINVAL;
> @@ -72,6 +75,12 @@ static int xgpu_nv_mailbox_rcv_msg(struct amdgpu_devic=
e *adev,
>  =09else if (reg !=3D event)
>  =09=09return -ENOENT;
>=20
> +=09/* host clears the msg buffer once it sees the ack */
> +=09msg[0] =3D reg;
> +=09msg[1] =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1);
> +=09msg[2] =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
> +=09msg[3] =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW3);
> +
>  =09xgpu_nv_mailbox_send_ack(adev);
>=20
>  =09return r;
> @@ -123,7 +132,8 @@ static void xgpu_nv_set_unrecov_err(struct amdgpu_dev=
ice *adev)
>  =09dev_err(adev->dev, "VF is in an unrecoverable state. Runtime Services=
 are halted.\n");
>  }
>=20
> -static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event e=
vent)
> +static int xgpu_nv_poll_msg(struct amdgpu_device *adev, enum idh_event e=
vent,
> +=09=09=09    u32 *msg)
>  {
>  =09int r;
>  =09uint64_t timeout, now;
> @@ -132,7 +142,7 @@ static int xgpu_nv_poll_msg(struct amdgpu_device *ade=
v, enum idh_event event)
>  =09timeout =3D now + NV_MAILBOX_POLL_MSG_TIMEDOUT;
>=20
>  =09do {
> -=09=09r =3D xgpu_nv_mailbox_rcv_msg(adev, event);
> +=09=09r =3D xgpu_nv_mailbox_rcv_msg(adev, event, msg);
>  =09=09if (!r) {
>  =09=09=09dev_dbg(adev->dev, "rcv_msg 0x%x after %llu ms\n",
>  =09=09=09=09=09event, NV_MAILBOX_POLL_MSG_TIMEDOUT - timeout + now);
> @@ -197,6 +207,7 @@ static int xgpu_nv_send_access_requests_with_param(st=
ruct amdgpu_device *adev,
>  {
>  =09struct amdgpu_virt *virt =3D &adev->virt;
>  =09int r =3D 0, retry =3D 1;
> +=09u32 msg[4] =3D {0};
>  =09enum idh_event event =3D -1;
>=20
>  =09mutex_lock(&virt->access_req_mutex);
> @@ -249,7 +260,7 @@ static int xgpu_nv_send_access_requests_with_param(st=
ruct amdgpu_device *adev,
>  =09}
>=20
>  =09if (event !=3D -1) {
> -=09=09r =3D xgpu_nv_poll_msg(adev, event);
> +=09=09r =3D xgpu_nv_poll_msg(adev, event, msg);
>  =09=09if (r) {
>  =09=09=09if (retry++ < 5)
>  =09=09=09=09goto send_request;
> @@ -261,15 +272,15 @@ static int xgpu_nv_send_access_requests_with_param(=
struct amdgpu_device *adev,
>  =09=09=09=09adev->virt.xchg.req_init_data_ver =3D 0;
>  =09=09} else {
>  =09=09=09if (req =3D=3D IDH_REQ_GPU_INIT_DATA) {
> -=09=09=09=09switch (RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1)) {
> +=09=09=09=09switch (msg[1]) {
>  =09=09=09=09case GPU_CRIT_REGION_V2:
>  =09=09=09=09=09adev->virt.xchg.req_init_data_ver =3D GPU_CRIT_REGION_V2;
> -=09=09=09=09=09adev->virt.xchg.header.offset =3D RREG32_NO_KIQ(mmMAILBOX=
_MSGBUF_RCV_DW2);
> -=09=09=09=09=09adev->virt.xchg.header.size_kb =3D RREG32_NO_KIQ(mmMAILBO=
X_MSGBUF_RCV_DW3);
> +=09=09=09=09=09adev->virt.xchg.header.offset =3D msg[2];
> +=09=09=09=09=09adev->virt.xchg.header.size_kb =3D msg[3];
>  =09=09=09=09=09break;
>  =09=09=09=09case GPU_CRIT_REGION_V3:
>  =09=09=09=09=09adev->virt.xchg.req_init_data_ver =3D GPU_CRIT_REGION_V3;
> -=09=09=09=09=09adev->virt.xchg.size =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_R=
CV_DW2);
> +=09=09=09=09=09adev->virt.xchg.size =3D msg[2];
>  =09=09=09=09=09break;
>  =09=09=09=09default:
>  =09=09=09=09=09adev->virt.xchg.req_init_data_ver =3D GPU_CRIT_REGION_V1;
> @@ -279,12 +290,10 @@ static int xgpu_nv_send_access_requests_with_param(=
struct amdgpu_device *adev,
>  =09=09=09=09}
>  =09=09=09}
>  =09=09=09if (req =3D=3D IDH_REQ_GPU_INIT_XCHG_REGION) {
> -=09=09=09=09switch (RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1)) {
> +=09=09=09=09switch (msg[1]) {
>  =09=09=09=09case GPU_CRIT_REGION_V3:
> -=09=09=09=09=09adev->virt.xchg.header.offset =3D
> -=09=09=09=09=09=09RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
> -=09=09=09=09=09adev->virt.xchg.header.size_kb =3D
> -=09=09=09=09=09=09RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW3);
> +=09=09=09=09=09adev->virt.xchg.header.offset =3D msg[2];
> +=09=09=09=09=09adev->virt.xchg.header.size_kb =3D msg[3];
>  =09=09=09=09=09break;
>  =09=09=09=09default:
>  =09=09=09=09=09break;
> @@ -293,25 +302,21 @@ static int xgpu_nv_send_access_requests_with_param(=
struct amdgpu_device *adev,
>  =09=09}
>=20
>  =09=09/* Retrieve checksum from mailbox2 */
> -=09=09if (req =3D=3D IDH_REQ_GPU_INIT_ACCESS || req =3D=3D IDH_REQ_GPU_R=
ESET_ACCESS) {
> -=09=09=09adev->virt.xchg.checksum_key =3D
> -=09=09=09=09RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
> -=09=09}
> +=09=09if (req =3D=3D IDH_REQ_GPU_INIT_ACCESS || req =3D=3D IDH_REQ_GPU_R=
ESET_ACCESS)
> +=09=09=09adev->virt.xchg.checksum_key =3D msg[2];
>=20
>  =09=09/* Retrieve PTL response from mailbox */
>  =09=09if (req =3D=3D IDH_REQ_PTL_UPDATE) {
> -=09=09=09u32 dw1 =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1);
> -=09=09=09u32 dw2 =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
> -=09=09=09u32 status =3D AMD_SRIOV_PTL_UNPACK_STATUS(dw1);
> +=09=09=09u32 status =3D AMD_SRIOV_PTL_UNPACK_STATUS(msg[1]);
>=20
>  =09=09=09if (status =3D=3D AMD_SRIOV_RESP_UNSUPPORTED) {
>  =09=09=09=09r =3D -EOPNOTSUPP;
>  =09=09=09} else if (status =3D=3D AMD_SRIOV_RESP_FAIL) {
>  =09=09=09=09r =3D -EIO;
>  =09=09=09} else {
> -=09=09=09=09adev->virt.ptl_state =3D AMD_SRIOV_PTL_UNPACK_STATE(dw1);
> -=09=09=09=09adev->virt.ptl_pref_format1 =3D AMD_SRIOV_PTL_UNPACK_FMT1(dw=
2);
> -=09=09=09=09adev->virt.ptl_pref_format2 =3D AMD_SRIOV_PTL_UNPACK_FMT2(dw=
2);
> +=09=09=09=09adev->virt.ptl_state =3D AMD_SRIOV_PTL_UNPACK_STATE(msg[1]);
> +=09=09=09=09adev->virt.ptl_pref_format1 =3D AMD_SRIOV_PTL_UNPACK_FMT1(ms=
g[2]);
> +=09=09=09=09adev->virt.ptl_pref_format2 =3D AMD_SRIOV_PTL_UNPACK_FMT2(ms=
g[2]);
>  =09=09=09}
>  =09=09}
>  =09}
> diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h b/drivers/gpu/drm/amd/=
amdgpu/mxgpu_nv.h
> index 39a0284c3c9c..601a062382d0 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h
> +++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.h
> @@ -86,6 +86,7 @@ void xgpu_nv_mailbox_put_irq(struct amdgpu_device *adev=
);
>=20
>  #define NV_MAIBOX_CONTROL_TRN_OFFSET_BYTE (mmMAILBOX_CONTROL * 4)
>  #define NV_MAIBOX_CONTROL_RCV_OFFSET_BYTE (NV_MAIBOX_CONTROL_TRN_OFFSET_=
BYTE + 1)
> +#define NV_MAILBOX_RCV_MSG_VALID BIT(0)
>=20
>  #define mmMAILBOX_MSGBUF_TRN_DW0 0xE56
>  #define mmMAILBOX_MSGBUF_TRN_DW1 0xE57
> --
> 2.34.1
>=20
> 
