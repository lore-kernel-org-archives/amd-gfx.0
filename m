Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09F1606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=rGqeOYBx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1A70310E773;
	Sun, 20 Dec 2026 11:04:36 +0000 (UTC)
Received: from mail-244104.protonmail.ch (mail-244104.protonmail.ch
 [109.224.244.104])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDB551138F8
 for <amd-gfx@lists.freedesktop.org>; Fri, 18 Dec 2026 17:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
 s=protonmail2; t=1797613473; x=1797872673;
 bh=Qzbb/ASe1JDZtN0mZvixbUQN/7l8gkCJ/ZNvDavhb8g=;
 h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
 Message-ID:BIMI-Selector;
 b=rGqeOYBxdRqfZRrIBGehglVm/swZDbk/WZlvLjfdadVLrrAEPgxYP/G/rthG3CbCq
 0YVuYToDklP8doWdVKfENYy6hGyn8KVPHrObrFk1Z0U80sgmbpzklHRbZ1XctoRCNM
 1r44BQBXfxxRif8HoStuCgLfeoQXJ3356OfhPV4aTH6GnK1LUU/oQjmZgw/ps0lusU
 TqAH2/n3ZaRs5XZZqETrE8jvP989AsfUvDE5fm3Hkjm+NTWZNkRYwEUKhBC4p/mrUF
 dZ0vnD1CvKqW5QdKCrV96qrk/KVcLf/FPm7/nO1hdv4VUy/MuTyj6exivenF2ImIEB
 J+qL/NNvxlnsQ==
Date: Fri, 18 Dec 2026 17:04:28 +0000
To: Alex Deucher <alexander.deucher@amd.com>
From: asmslayer <asmslayer@proton.me>
Cc: amd-gfx@lists.freedesktop.org,
 Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>,
 Michael Chen <michael.chen@amd.com>
Subject: Re: [PATCH] drm/amdgpu/mes12: send MES limit_single_process change on
 the scheduler pipe
Message-ID: <1mcGomS2HXM0TsguuHmZKSkGQLi4Vk2NBqcQarrStM3295pZLBCbkionDvXl6DoATltnE4fHO68BNy14ZZT7bcoxtx3qNAzjuwiAweYFC5Y=@proton.me>
In-Reply-To: <20261218162808.817335-1-alexander.deucher@amd.com>
References: <20261218162808.817335-1-alexander.deucher@amd.com>
Feedback-ID: 192483054:user:proton
X-Pm-Message-ID: fa41b22e14ffa5fa0c5138c47efaa3f93b87fbab
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:28 +0000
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

Hi Alex,

Thanks for tracking this down and fixing it.

If you send a v2 (sashiko-bot flagged a missing Fixes: tag), could you add =
a Reported-by line?

Reported-by: Erenay =C3=96zkan <asmslayer@proton.me>

The original report to security@kernel.org and AMD PSIRT that led to
this investigation was submitted on 2026-11-29.

Thanks,
Erenay




Alex Deucher <alexander.deucher@amd.com>, 18 Aral=C4=B1k 2026 Cuma saat 10:=
28 =C3=96=C3=96 tarihinde =C5=9Funu yazd=C4=B1:

> MESAPI_MISC__CHANGE_CONFIG was submitted on the KIQ pipe. Force it to
> AMDGPU_MES_SCHED_PIPE, which is the scheduler that enforces
> limit_single_process.
>=20
> Cc: <asmslayer@proton.me>
> Cc: Srinivasan Shanmugam <srinivasan.shanmugam@amd.com>
> Cc: Michael Chen <michael.chen@amd.com>
> Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/mes_v12_0.c | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c b/drivers/gpu/drm/amd=
/amdgpu/mes_v12_0.c
> index 311c4e3cf9825..5803b9b782709 100644
> --- a/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
> +++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_0.c
> @@ -999,6 +999,8 @@ static int mes_v12_0_misc_op(struct amdgpu_mes *mes,
>  =09=09=09=09MESAPI_MISC__CHANGE_CONFIG_OPTION_LIMIT_SINGLE_PROCESS;
>  =09=09misc_pkt.change_config.option.bits.limit_single_process =3D
>  =09=09=09=09input->change_config.option.limit_single_process;
> +=09=09/* The scheduler pipe is the one that enforces this. */
> +=09=09pipe =3D AMDGPU_MES_SCHED_PIPE;
>  =09=09break;
>  =09case MES_MISC_OP_SETUP_MES_DBGEXT:
>  =09=09/* The log buffer attaches to the pipe that receives this packet. =
*/
> --
> 2.56.1
>=20
> 
