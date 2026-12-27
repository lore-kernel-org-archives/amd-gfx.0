Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2C18606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:25:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTzrXJyO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 27A5F10EAF8;
	Mon, 28 Dec 2026 08:25:42 +0000 (UTC)
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com
 [209.85.221.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AC8A610E09C
 for <amd-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 20:53:11 +0000 (UTC)
Received: by mail-wr1-f46.google.com with SMTP id
 ffacd0b85a97d-4efdb556955so2537902f8f.3
 for <amd-gfx@lists.freedesktop.org>; Sun, 27 Dec 2026 12:53:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798404790; cv=none;
 d=google.com; s=arc-20260327;
 b=qwovPfSqv2Jn813gj5yhltF7jHIdf1xsvd0HzcH4GeUdfVBZdHX4OpmTs9hkiwK113
 Pm+Ju1HEo4ex5NhqrAUNR47kVvq9/yDZCVz/9FPXt/8nubaa5sOD6fEjoo42+ppgxtsg
 77FB8GjjNgcgcOd8Uby3++6Xi/dE4aC32MNp5fmMDhv0FqAOZFnzVR7c+CJ+FePbBoeM
 PvBIEGJDifSVNwzGbmRv2slsEn8oQE9MIQp1ix3t09JppGzuHYXbyCkmRRXqdQKGffWJ
 dKcbVVSs9mdy+NZonsQWQ5wzS/dzQAZzvYyHZceOwU5nTT8bDpPDdTWfAuy2BH7YvU18
 3YGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=36jkOyU4S4rYSVRxe7uTcok9eASznLrh6fkMZG6k//g=;
 fh=tQf3f0en9ZB8KhXb8NoCLotfdVr+hy2jN4SeZTjc0oM=;
 b=D6evPvh8FMwz+NByUZ5ukL/Ppaw6vTY1/cqeU75ki9qVTEadARcdw28OjsYlBuvTaH
 Q9aCfiuJENpvcb8KThMsuX59WZRAL53RgZSMXFaPVsq/Eakw59o2h8Xhhjb7VIqHP0JZ
 8XUmzkAPd/6A3Ig+J2lvHu+V4ClzLDenjSaSiwmhZEvJiNbPfNXEjN1QmqCPqRX9jXwy
 Y3DGYcQDVEowtG62wmYt9ybprssllaBjE3d1rCJSnjEfz5bG+jWNwWTXao1UQ2AZXb8E
 aQac0Q/CH87dU4s4sBqs8BUEocuKaNhJ7WWU8FFpT/RUpsN7BDVGigWwsTQIiVjKgXV1
 vgTQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798404790; x=1799009590; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=36jkOyU4S4rYSVRxe7uTcok9eASznLrh6fkMZG6k//g=;
 b=FTzrXJyOGlH6uYUfzTfLkTdPzvietRRR13z8AG+7+8/N/iZ8TuinfuzI8wX2BjYJPy
 7FSHKopoJFo7WAx7CZ22HftNRjPWZ9vfKA6b+2S0DqQfji0TAZcGs8umYmfh6da4+ygY
 2qXWSU5DD8SfkCHbjFOEsnV3wRda086yxtredKZU13imHt5G+q7wyON0mSY1kU1ElW0N
 4+tgqVI9bL4i0GE/6YU0eMrYOPrRzNTy/YrYY8lZB9qYN2IDVG3iQQF6y8MRy0m2hDVL
 Sd/74EXrF1vd82P/bpdqsgSZJ/3cS4DlMq2aBrqBVb9PaammiaSFamlDYZv9VLxZ4TNX
 r5kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798404790; x=1799009590;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=36jkOyU4S4rYSVRxe7uTcok9eASznLrh6fkMZG6k//g=;
 b=uw/8K0P1g6ePPu564S+BJmbbbYWxA9v4Zp1pPjXBJ1VmG0up3PXGLqqELvwIdNOS06
 1R8rg77Rm4Hh/ZuiHI4+aNTMpRTW1LFRkmdfB6fMAiOuHSl8uLYW+8cRV2EG+18ABQGq
 /77lRcxKBnLDlORFL+DYb+kj8E7mAUuI7gbRlWUIs/OJMUp9x6AavKa4Emmk28fx+7g8
 66V5oNvsn2V+kAASw3rbVqCByA6xS7R2zb3aK3aT1tQC2X3xlAP2T6cfrp5hZEXfny7Z
 TX1pXU8a0NPCsHxukb8N8ngpEvgJyL8R2XDyOU2RpdJnD62/uXba5/7B1YZxq1cOlVau
 cYXQ==
X-Gm-Message-State: AB4q+uEi6pMBQa6C0yZYN0efXCcXPXKia2Ya7giC9OewgUPJRpJUaCVR
 88WwdRpfpYsdDQi8mlfqByFo8k/TmxpXVs4vqCRkUyeyxZYBM9XD8LSsRrPEXZ/pMFMTlcnWZ7o
 Tp0MjDz9L8qq00e6TQOgBSWz1X54j3Lo=
X-Gm-Gg: AZFdTZd2wbTRY7oC3DoNhIWARDjTfxK6HEmM0GmW+InsJNn/zcOhbh97FoCXa/wnHCp
 TK3DOqsLfnusc0PFpJw6tSqcXyHCpIc++G5Thd6NT++jWnhpMi2yFAEyHMdckd29hvHDLOm1E2s
 oQrXtbEP5oWTmCJWcehou6ra7nsMeTIYGhTT2aQ6wCXuI2vbC1ACh96l0RNugosftekHMZn2wNz
 uSdo7yVI3Oj5gZn0vuWndiEIPHwxz9eOS/tiV+ujkpNV58bmoZdR5wuvVYwKOi3a28mWdz6dDwK
 J0DDyqEjZFZHmnM4o3ta4l7VeUKQeGNCcz6cmzSouUf/o4GatH4rrcKCKIsnJJfLxklUDPPMUFr
 tHSaJXbGA1Y37EwBMmkX/NfHBqXcfT8FEjjjAS7spWQYEOArT79yoxDpPbW5A6DTs3E9RL+nOAF
 He4pnFwREdrug/w2gpLTqnHpnpPlbgtcn8uOSO
X-Received: by 2002:a05:6000:a92:b0:4ab:f0ca:853e with SMTP id
 ffacd0b85a97d-4f00af241damr21472643f8f.10.1798404789666; Sun, 27 Dec 2026
 12:53:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261227190710.877490-1-gyula.sbk@gmail.com>
 <20261227190710.877490-3-gyula.sbk@gmail.com>
 <sashiko-outbox-289771@kernel.org>
In-Reply-To: <sashiko-outbox-289771@kernel.org>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Sun, 27 Dec 2026 21:52:58 +0100
X-Gm-Features: Aa3M54pCW7ewCpldxNR4hUrvPScxizqC4XrVFnc3a17ecIRffwRNFIpeneSeR-w
Message-ID: <CADpv5=0UUbrhQKH7Y=ckc_4PTDe4gV4UoqHB4YCW8HtP94mScw@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:40 +0000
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Should AMDGPU_PL_DOORBELL also be removed from the AMDGPU_PTE_SYSTEM check
> immediately below?
>
> With AMDGPU_PTE_VALID cleared and AMDGPU_PTE_SYSTEM still set, a 2 MiB
> doorbell mapping passes AMDGPU_PTE_SYSTEM into amdgpu_gmc_get_vm_pde().
> gmc_v12_1_get_vm_pde() expects invalid PDEs to leave AMDGPU_PTE_SYSTEM
> clear and adds AMDGPU_PTE_SNOOPED, producing AMDGPU_VM_NORETRY_FLAGS_GFX12.

The system bit does stay set, but without the valid bit an access
through the entry still faults. On GFX12.1 the PDE then matches the
no-retry encoding, which only picks the kind of fault, and GFX12.1
always runs with noretry=1 anyway.

> On pre-Vega10 GPUs, clearing AMDGPU_PTE_VALID also skips the huge-page
> descent in amdgpu_vm_ptes_update(), writing AMDGPU_PTE_SYSTEM into a PDE
> bit that must remain 0.

With the default module parameters those chips use a 10-bit block size
and a 9-bit fragment size, so the doorbell PTE is still written at the
PTB level and never into a PDE.

If you'd rather have the entry look like a cleared one, I can drop
AMDGPU_PL_DOORBELL from the system check as well in a v2.
