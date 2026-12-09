Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD1B9606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 03:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g7K/3KWP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C58A10E4DE;
	Wed,  9 Dec 2026 03:50:56 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 349BF10E4DE
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 03:50:50 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E324E41267;
 Wed,  9 Dec 2026 03:50:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3E861F0092B;
 Wed,  9 Dec 2026 03:50:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796788249;
 bh=Y+9oEXqQ74ZHfuVEIhwfbGg0AywHWnvqrkBzW3udgXQ=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=g7K/3KWPJpPzg9UBzaofA+nOh+IGFAKE31OaH6mGAdRpGEYDOxeDf2JxJkE/hDpE/
 sB5F387+1trgWuLN6m+1TkXEFt5eCZ7XR9OVLyw2bvsalrexZDG38M+QA1BZohs/N2
 gRtbMoEg5kmrAO4zOzivj2aE3U/VqJHCRkUDPK6jSXTSyKz0uhcsEwWyLpx+w1E5td
 fFAoiunOlcpvA5q1v/ro4RdjGq311dca0lL80tNXfGCRhmF3lRapPhJVOshRe2y8pp
 RN8v0o78XdeHTVJ9MWZbdE9XadQ4tOqx/qKdIquAeWgv/JkQrAARL5eGeltYEoTeu9
 ZXb7dNxHoIgkQ==
Message-ID: <sashiko-outbox-257998@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] drm/amdgpu: Read nv mailbox payload before acking
 the host
To: "YuBiao Wang" <YuBiao.Wang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209033402.3214463-1-YuBiao.Wang@amd.com>
References: <20261203052517.1737243-1-YuBiao.Wang@amd.com>
 <20261209033402.3214463-1-YuBiao.Wang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 03:50:49 +0000
X-BeenThere: amd-gfx@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Discussion list for AMD gfx <amd-gfx.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/amd-gfx>
List-Post: <mailto:amd-gfx@lists.freedesktop.org>
List-Help: <mailto:amd-gfx-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/amd-gfx>,
 <mailto:amd-gfx-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "amd-gfx" <amd-gfx-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/amdgpu: RCV_MSG_VALID TOCTOU race in
  xgpu_nv_mailbox_rcv_msg()
- [Low] drm/amdgpu: missing Fixes trailer for commit 3636169cc0e1
--

commit ce3cb79f49cf3641d02b00c70d73012d35317e25
Author: YuBiao Wang <YuBiao.Wang@amd.com>

> drm/amdgpu: Read nv mailbox payload before acking the host
>
> The VF accepts a host message as soon as RCV_DW0 matches, without
> checking RCV_MSG_VALID, and reads DW1-DW3 only after acking, by which
> time the host may have cleared the buffer, so multi-dword replies such
> as the CRIT_REGION_V3 size can be read as 0. Wait for RCV_MSG_VALID and
> snapshot DW0-DW3 before sending the ack.
>
> Signed-off-by: YuBiao Wang <YuBiao.Wang@amd.com>

[Severity: Low]
This fixes a race in the mailbox receive path that has been present since
commit 3636169cc0e1 ("drm/amdgpu: Add SRIOV mailbox backend for Navi1x").
Should this include:

  Fixes: 3636169cc0e1 ("drm/amdgpu: Add SRIOV mailbox backend for Navi1x")

> diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c b/drivers/gpu/drm/amd/=
amdgpu/mxgpu_nv.c
> index f6e99b07c0746..0ced170cd1ca9 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c
> @@ -59,11 +59,14 @@ static enum idh_event xgpu_nv_mailbox_peek_msg(struct=
 amdgpu_device *adev)
> =20
> =20
>  static int xgpu_nv_mailbox_rcv_msg(struct amdgpu_device *adev,
> -				   enum idh_event event)
> +				   enum idh_event event, u32 *msg)
>  {
>  	int r =3D 0;
>  	u32 reg;
> =20
> +	if (!(RREG8(NV_MAIBOX_CONTROL_RCV_OFFSET_BYTE) & NV_MAILBOX_RCV_MSG_VAL=
ID))
> +		return -ENOENT;
> +
>  	reg =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW0);
>  	if (reg =3D=3D IDH_FAIL)
>  		r =3D -EINVAL;
> @@ -72,6 +75,12 @@ static int xgpu_nv_mailbox_rcv_msg(struct amdgpu_devic=
e *adev,
>  	else if (reg !=3D event)
>  		return -ENOENT;
> =20
> +	/* host clears the msg buffer once it sees the ack */
> +	msg[0] =3D reg;
> +	msg[1] =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW1);
> +	msg[2] =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW2);
> +	msg[3] =3D RREG32_NO_KIQ(mmMAILBOX_MSGBUF_RCV_DW3);
> +
>  	xgpu_nv_mailbox_send_ack(adev);
> =20
>  	return r;

[Severity: Medium]
Can xgpu_nv_mailbox_rcv_irq() race with xgpu_nv_mailbox_rcv_msg() between
checking NV_MAILBOX_RCV_MSG_VALID and reading RCV_DW0-DW3?

xgpu_nv_mailbox_rcv_msg() runs in preemptible process context with IRQs
enabled, holding only virt->access_req_mutex.  xgpu_nv_mailbox_rcv_irq()
runs in hardirq context with no shared lock and acknowledges unsolicited
host notifications such as IDH_RAS_BAD_PAGES_NOTIFICATION:

xgpu_nv_mailbox_rcv_msg(..., IDH_PTL_UPDATE_READY, msg)
  RREG8(...RCV_OFFSET_BYTE) & RCV_MSG_VALID  (1, for RAS notification)
  <hardirq>
    xgpu_nv_mailbox_rcv_irq()
      xgpu_nv_mailbox_peek_msg()  -> IDH_RAS_BAD_PAGES_NOTIFICATION
      xgpu_nv_mailbox_send_ack()
      /* host clears RCV_MSG_VALID, starts writing PTL reply DW0 */
  RREG32_NO_KIQ(RCV_DW0)  -> IDH_PTL_UPDATE_READY
  msg[1..3] =3D RREG32_NO_KIQ(RCV_DW1..DW3)  <-- incomplete/zeroed payload
  xgpu_nv_mailbox_send_ack()               <-- acks before RCV_MSG_VALID

When this happens during a runtime multi-dword request such as
IDH_REQ_PTL_UPDATE, the caller can consume zeroed or incomplete DW1-DW2
values (misreporting the PTL status and state) and ack the host before
RCV_MSG_VALID is set.

Serializing xgpu_nv_mailbox_rcv_msg() and xgpu_nv_mailbox_rcv_irq() with
an IRQ-safe spinlock around the RCV_MSG_VALID check, payload reads, and
ack would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209033402.3214=
463-1-YuBiao.Wang@amd.com?part=3D1
