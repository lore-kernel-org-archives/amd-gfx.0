Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B8E606A31A
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 18:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QKPPJBBh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 870F210E5FC;
	Wed,  9 Dec 2026 18:53:17 +0000 (UTC)
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com
 [209.85.161.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2A47910E5FC
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 18:53:12 +0000 (UTC)
Received: by mail-oo1-f45.google.com with SMTP id
 006d021491bc7-71acd8968cdso59974eaf.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 09 Dec 2026 10:53:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796842391; cv=none;
 d=google.com; s=arc-20260327;
 b=hrIjXpTHrvh1T6ZWsvRBZs+2Iy0wmo07bxe9X5BgMe4kAz6DFHwxGhGEzJEZQpKNQg
 5h9FvfK5ZE8qGODNkmTcBv69UiTq4lhqnDi/+sE6yac3d0ecO9jAhmZPaJmbpU61vwDs
 my5I6m6csu+tPDKH6zkQZLU9AzKY4GOLmK9Z44/nVCbgkN6BZraiNsoCSNl5EYyYuXT4
 mnbPawpWzG1rKFh0i+CgEL/DADChhYgcynCEnRwKoj2uJWQeU1a+JTyCeP85eJvofXMP
 wrNFE/ei5TETrBiMN6lLtIGPT3XC38G7B41neP3/m+QLEPmF0QVgdfT+Ofn4FgLeAcE1
 cdMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=mB9OPYbdI1/qixRqQxFoRI86SufjbImaOl9bqEO9+H4=;
 fh=EHHRMOcBtY1PEvEcQ6kBwcJU7Axdlgl4A/7KivsLdNA=;
 b=ppYO00ocOgQsUhy+w+pomfK4wFMIf4yCBKff2qzxcXcSQvgtErMTqOKS/jusPI776S
 KyfrtkWdF1NiMvFZejuv2Vu5sBi2Rd/MCkJPIgVT8yXlqW+Co4E9mW/DFWwF7FYBnuqS
 F0sCVHpubO568djaZVTp2pxo9j2tkEfkCPQviGAcQMi1m7W7qj+VK2zKKD1OKHi19CSt
 RT3c6vT4cAW//OA4/tKIbk2C1n6Bmca26bAMsQuaef3Rgl9QpWJ4xWxv6q9dCv5FAzGp
 yBA/1+ZyaFoXld6D9gPWixmUT5SDFkytv6pUr5+r0mzVus7W79JK8IeI8DB94/sVj5ef
 +Jyw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796842391; x=1797447191; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=mB9OPYbdI1/qixRqQxFoRI86SufjbImaOl9bqEO9+H4=;
 b=QKPPJBBhcPfCQnopgtXTH6/glPpE2ciPXW0bnI1IUMmU5P/mKqpVKOTqaMXqOfFul6
 vYLzZ5BRVc8aRDth8ZpJEjt8UbRmah57eUVrt88kJ28qnJFL7sTZkMSxfsB52ziMl2DZ
 WSMeakCLedxZzrv4Xsjc64YDyRoHkEEGiT5+XrWDM/gKRz1UEAQKnnewJOAkQq3lRCQt
 y1F3sCOd0NSkAIGjuof5CZt05vwgUiUe8S4OLqDbEJx6I8D3+oojPX4UEN59GaadHKka
 DFId22TJX5KvApGVbW8MurDabY2tkrRJH5MApUm20VjJvZwKNQKjVPqJcPfahWetElyd
 AtuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796842391; x=1797447191;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=mB9OPYbdI1/qixRqQxFoRI86SufjbImaOl9bqEO9+H4=;
 b=XqdqD/mVpw9iFRC8W11VLCBnonhjBZ3siB5NmraZv+hk1WKiJGT2mlOF+SPwVelCXf
 BddkZrf0Cw853FYcfNYVrizpYKp5uvT4UBnTsuCQAdnmlTtTcnTKw+LLKaoVS3IePwVq
 F4Ex3KlB4cphHWnjtQNVFqZaA5xQVsEnn7Rcb6+xPpa94MZWeEcIKzUDSaJAHUo4TWzQ
 bZ2h6v7NSMf6Nq+AhRaU3U/nSvQN+JT4Traf+G476QUH4LjG795d9ZLKFRh7Uzy4BTft
 T3TgocaKpfuYXtptxDrZ0BI/FJwgZ4F3itOa20IXSq8gkycqieGrxFZcCQJk18nw5AKs
 9g6A==
X-Forwarded-Encrypted: i=1;
 AL+hErFV8wA1N/uSXqpwcjCui2TWTvijMGUaT8RS+SyJDQjpV/LrSHzuQuCTnSMGcSr6SXI0BkVnBTlr@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+5NGisc9zRFH8vVLcSojQ2tTlBcRkbYt5ROEDSAcf0DsBf+rDd
 p2Tu/b7LmvrhX7WSP6BG1TxZGNuxEw/0bWfKDJdhZdSgOuJwUxe36Gl+wrCsE9jJfJ3w57kaxsd
 y4MwCQQl8SUyLIPFbDjcPwJAb2MyU010=
X-Gm-Gg: AZFdTZdcQi1uMam/PPfApGTb1K9+CwLsBwwJuHcKGO6DiMTrDv91KrfizOqqBg4kjdR
 knx/lFnOwy8dYJY0vK0LT3I5h8L+4V7gzbNcDMu3vMeo7NrpEKxeG9CbbwgA275cIBxc+GR0k7T
 zizdSl5M8hcaHKTB5pwDZsh9h5zeO5O5Ry6vaxxIE1ZiVvq9LlaHI8dNgPskK/OPyOQzXj+sPOA
 sJuW5TBVun9pG0LK0+gRxL4ByonlqG6DxiceRn/BJXiPoRvrnLg4sp0MQ+X9npkjuV/It8FkfAT
 cXsjNx2uayis+Llz9v9VTeZzAYE6kFOry9okPTFjGrmLVU2Erurk8xzVJi8QePdDszTPnpFp5dT
 H1Z9HabfsJJ96A8dk5kGcKnffugEK7l4LItwDDEF53TRivk35cLVV3OLHb9k9z4d4aRr6vPFX9X
 mpyF4bEFUeBGl/x9KQ/sTB28dNQnWhrlhYPg0EfRanDEpJQzpDu1YTp3sdD8UG5EnjkIqvRjoNE
 eBTNuGT
X-Received: by 2002:a05:6820:83c4:10b0:6d9:f62c:2698 with SMTP id
 006d021491bc7-71c2aa3dfe0mr2969882eaf.1.1796842391200; Wed, 09 Dec 2026
 10:53:11 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208-amd-staging-drm-next-v1-1-c69f7abdb413@amd.com>
 <09ec55d7-4cde-4e8c-a01d-09dbd3b77e58@amd.com>
 <12ef1706-b43f-4c93-b7d2-9e3978c18e18@amd.com>
 <20261209145111.GA1974478@rocinante>
In-Reply-To: <20261209145111.GA1974478@rocinante>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Wed, 9 Dec 2026 13:52:59 -0500
X-Gm-Features: Aa3M54pjZxpVoSDOiDymrByxG-CdCiuw-JI6F0s9OqteDyj_WW-3elbnsbYVMnY
Message-ID: <CADnq5_NPe0r3dU0pWd3ahGqaPtE7LoEQJ=T37peZdFKGPEixkQ@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: add an apu sysfs file
To: =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
Cc: Mario Limonciello <mario.limonciello@amd.com>, "Lazar,
 Lijo" <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 9, 2026 at 10:26=E2=80=AFAM Krzysztof Wilczy=C5=84ski
<kwilczynski@kernel.org> wrote:
>
> Hello,
>
> > > > Scripting software currently has no direct way to tell whether an a=
mdgpu
> > > > device is an APU or a dGPU, and has to infer it from heuristics suc=
h as
> > > > the presence of other sysfs files or PCI IDs.  Lower level software
> > > > could use an IOCTL.
> > > >
> > > > Add a read-only apu file that reports 1 for an APU and 0 for a disc=
rete
> > > > GPU, and document it in the amdgpu driver-misc documentation.
> > >
> > > An indirect way is - for a discrete board, we keep a board_info
> > > attribute. That will be missing for APU
> > >
> > > https://github.com/torvalds/linux/blob/master/drivers/gpu/drm/amd/
> > > amdgpu/amdgpu_device.c#L386
> > >
> >
> > Yeah; there's a variety of indirect ways.  Another is to look for 'rom'=
 file
> > missing or not.
>
> To add a bit of colour here...
>
> The idea here was to have something simple, easy to use and always presen=
t,
> such that we wouldn't have to handle odd adjacent attributes, any sort of
> path presence or absence checks, error codes (e.g., do I get -EINVAL or
> -ENOTSUPP when I access this attribute?; both are pain to deal with from
> shell scripts), etc., or as an alternative having to write more/dedicated
> code to query ioctls (which would require some environments to at least
> have large Python or Perl distribution installed just to query a single
> data point, albeit not really a kernel problem, I know).
>
> Hence, the "apu" on AMD platforms, and perhaps "dgfx" on Intel for i915 a=
nd
> xe, just to keep things aligned with vendor-preferred nomenclature.
>
> > I think if we don't do this patch we should at least document the way t=
hat
> > everyone should use.
>
> If not other way, yes. :)

Can we add something to drm/accel in general rather than having each
driver roll their own?  I think a dGPU check makes more sense because
I think there are probably more integrated GPUs out there than
discrete.

Alex
