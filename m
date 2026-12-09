Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDB81606A32D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 06:48:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KXEmTXFc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48B6310FFAE;
	Wed,  9 Dec 2026 06:48:33 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E7D3610FF28
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 06:48:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B13E74470D;
 Wed,  9 Dec 2026 06:48:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80CA71F0092B;
 Wed,  9 Dec 2026 06:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796798906;
 bh=jAgz5PaIyWh3na5E0J5QSOU8LI2jE1cxyYScjhqKM4M=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=KXEmTXFcy5VHRsKqi8jpzBnWhaFY6vNvRtF2iCkqloZnVdRhmljgHjRK8AyUX92bF
 amdO6+0q+ZRSBrOoOTE5WTICga/ZJxloLpldZJNRdU1CNGJiVLpbjse/DQHazX0aDI
 CjbhWnw2p52UX3aAOH8T8Z0iFf7sP9wNAG3pXd8F6iUpFAF9p7torWbB7LiGYPwKti
 8jjL1wWcn+c7UmHOT+7wQTjxE5fJpOcj3GmjWVDpkHoKZU59UNhcDva1u8qqIMdJcl
 BEAOiYYLmmyMrbaIQ8ofrMj07NeVR/mbUkd9YNIh5D5rwH1NQkJniScQa088TjjtPf
 HH+xDUjOyCGyg==
Message-ID: <sashiko-outbox-258167@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] drm/amdgpu: Read nv mailbox payload before acking
 the host
To: "YuBiao Wang" <YuBiao.Wang@amd.com>, amd-gfx@lists.freedesktop.org
In-Reply-To: <20261209063002.3255021-1-YuBiao.Wang@amd.com>
References: <20261203052517.1737243-1-YuBiao.Wang@amd.com>
 <20261209063002.3255021-1-YuBiao.Wang@amd.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 06:48:26 +0000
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
- [Medium] drm/amdgpu: TOCTOU race on RCV_MSG_VALID in
  xgpu_nv_mailbox_rcv_msg()
- [Low] drm/amdgpu: missing Fixes trailer for commit 3636169cc0e1
--

commit eab75d960d93e4529ac6e9838e9812f9d3112379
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
This fixes a bug in the Navi SR-IOV mailbox receive path introduced when
the backend was added.  Should this include:

  Fixes: 3636169cc0e1 ("drm/amdgpu: Add SRIOV mailbox backend for Navi1x")

> diff --git a/drivers/gpu/drm/amd/amdgpu/mxgpu_nv.c b/drivers/gpu/drm/amd/=
amdgpu/mxgpu_nv.c
> index f6e99b07c0746..9aff187acad39 100644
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
Can xgpu_nv_mailbox_rcv_msg() still race with xgpu_nv_mailbox_rcv_irq()
between checking NV_MAILBOX_RCV_MSG_VALID and reading RCV_DW0..DW3?

xgpu_nv_mailbox_rcv_msg() runs in process context with IRQs enabled and
only holds virt->access_req_mutex, while xgpu_nv_mailbox_rcv_irq() (and
xgpu_ai_mailbox_rcv_irq() on GC 9.4.3/9.4.4/9.5.0 VFs) acks async host
notifications such as IDH_RAS_BAD_PAGES_NOTIFICATION from hardirq context
with no shared lock:

CPU0                                    Host
----                                    ----
                                        writes async msg + RCV_MSG_VALID
xgpu_nv_mailbox_rcv_msg()
  RREG8(...) & RCV_MSG_VALID  (true)
  <hardirq>
    xgpu_nv_mailbox_rcv_irq()
      xgpu_nv_mailbox_send_ack()
                                        clears buffer, writes RCV_DW0
                                        (RCV_DW1..3 / VALID not yet set)
  reg =3D RREG32_NO_KIQ(RCV_DW0)
  msg[1..3] =3D RREG32_NO_KIQ(DW1..3)     <-- reads incomplete/zero payload
  xgpu_nv_mailbox_send_ack()

For a runtime request like IDH_REQ_PTL_UPDATE, a zeroed msg[1] unpacks as
AMD_SRIOV_RESP_SUCCESS, silently reporting success while overwriting
adev->virt.ptl_state and preferred formats with zeros, and sending an
early ack before the host asserts RCV_MSG_VALID.

Protecting the RCV_MSG_VALID check, DW0..DW3 snapshot, and ack with a
spin_lock_irqsave() shared with the receive IRQ handler would close this
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209063002.3255=
021-1-YuBiao.Wang@amd.com?part=3D1
