Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F37A606A329
	for <amd-gfx@archiver.kernel.org>; Mon, 14 Dec 2026 16:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SEi9JXVQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3787910EC14;
	Mon, 14 Dec 2026 16:43:03 +0000 (UTC)
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com
 [209.85.167.50])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AAA4810EC14
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 16:42:57 +0000 (UTC)
Received: by mail-lf1-f50.google.com with SMTP id
 2adb3069b0e04-5c39fd557d5so3127207e87.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 08:42:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266576; cv=none;
 d=google.com; s=arc-20260327;
 b=GRZ8DMJ88kp5O/ONNPuEAZ1UGbaruxa0R7o1r0kLBTObeRkl75GJn8hcSl15O/Rcu5
 NnN13p+jmCo6Y1hrDbfc70wf1kDHUpsKy/CcQlqcPOWdVFaFZH3U0Whu7PNgtM6KJ7Ds
 HWKqUPXWna7P/rSjOBcKYXhwle8koUwNxTmfU6t2Wrwl/lfEptS9SLLLnWDtJODuIljH
 FsFTneKaxrI8cUVX//hV/dhaVe1fTeOi1A/ji5NT8N6Yv052y5zYk8Bx/5qwdRVgvIGw
 W4KiBNYnROIRqwxs3LZwHj8JG9zyl/GpK+pI+UTXbicuWLRboyECeVfihpna/Ufij4Ay
 pSFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Nx3MX0Fe3S6LsGRjxBwfNqEg27gYYq9FE0qKoa5D4zQ=;
 fh=KkBEn6cwHYw+bT1zgoFeTn0gfKDqcAqogAR2Y17+WRc=;
 b=ZyYdcJoqnx+g284H9T2Q/nDqwWIjBCK4z4mzluEeH/7b2dYWha5RVQs1eVGcPkpB1v
 4JICEbyp0FeLmRceS1qVGOzcGtWekjSRTF1sgodRAg7mAN6HaqSLpcXvc9xOJ9v9v0lP
 b9RBXpdEl07qziWLVs72UpksUJ0HPcQpztqLohJ9ruWiGV2zP+B1l14iT8l8Sqh+AF3c
 jNl7wdVpMKkA6oV3hvrpeW05Hj+7rhFmJfWyn1EHvD2U3lFBncMaz6EP7ip8w72MeauZ
 72SgRjFc0BkXNg3YAsqS6c+eDuHAStRcRZh2GEWpuGNw5J5Wa/VIZf52fTpe/oVnFzp5
 tFGQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797266576; x=1797871376; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Nx3MX0Fe3S6LsGRjxBwfNqEg27gYYq9FE0qKoa5D4zQ=;
 b=SEi9JXVQE7x8XO2PmJQSAA9VwvMwhGPlxjbyZ340VugGuP1ICUy1XWql5xtBXEcYH7
 fHUEsN7zd4Rr1kp6lE9RrRalQrEOmfVmKFXsOhfnMoOL6PFPKmDO9kTj39XXF06h8La2
 dRI2ShBfzTiyH+5+iFuAc2dKd9ADnkv/+rbarx+9ib+lv7wOBzUzOdm/dG70zhFqyifI
 SgW0RciSaqMS/5V3m9/43YWeMUZsdisUslXZ1nMk4XOtd+Xb+r0iGhl1i6gpuVkbS0hT
 RPVHz5aISPsX+krv2ICPI0ebSPIK3sDckN1JkW2QC72uCIHP05SOm7cu1a7AFYYdy/nn
 2VJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797266576; x=1797871376;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Nx3MX0Fe3S6LsGRjxBwfNqEg27gYYq9FE0qKoa5D4zQ=;
 b=bd/uWWHhY2zNuJpgeDI1SPBcYtnzh5Ttb2kK66C5w0OCEgME5BaobwZtvEVcJxNQ/f
 /1Ad6ft55jXNfcvcAZ/KlEX0hIPNiTsDPTh17M9k/QFofpiFap2JTyF7gZCsLJnSdIYl
 YZvk+ZEXuq6Fwqojefw6eo9eTlW0V5HsH2rYNu6FThF9jpDriZ8JCZckoHfloGTCamS7
 P9z/FAwUmjjxt3hV7kFvWrAS6f5sxDhrPFv2jAt6lpjq+1NhpuRN7HB4DNALh/67dECu
 n5YXwI2C+egiLJ452Tte9kgLHuz7nB/2Wq7CUq6DEfX0utwCJwXrRwVrNKHfy8nkjceE
 5oOw==
X-Forwarded-Encrypted: i=1;
 AL+hErF2elqEEknqOPhnNT4Hry5G/nE4gI5wTdI0WcbxaioSJ2yfjCLWCk/CyDupyqknyvH4JYSBP8N/@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG+XBCi+0NQHRs6kfbg7NKbJ9CNF+InvGyWm6vYQnftRcy7gfQD
 61yqJOMHSoE00Rpx3637ESVUlEfF0pUXm2SNODoYa3wDDV4nXH5YGIsdmbhNY/0SlJu0sYIJf99
 McETzjl9HIipkyIlzkl61TD7EQ5ZoJKo=
X-Gm-Gg: AZFdTZeHM8UD4wfWpVn9PDMjxX4k2m9iU6d44XKAfq1M7vsKSKlmNsZ5PeQRcFjiq5+
 L2JSODo+tQSrtiPtaYWqMfqoyaKX/v+7ZfUks21hxb2Vpr1wC5CLbqY1X/qfy2LUrB/rgM2xDAP
 Oh7WKBrzdFiLpj1DUL1QWZjUUmd2zp1i7aoJfD0A2+qxMvq80S9+E8AxXOoODefFpb7+vwxWjei
 dxPCINTT5q9vSZhmN9HQ3hTWkoWDmv7By3G2I28WalaY6MZnipyCWEAKQoAjeXEcozdIxqZ16Sx
 aJ2ZGzozvdjtf0CaEdZL/xrUzSIV+/hUhrJYXA+sJTfULFUAAnrGbeSETCl2sVQjUXo3+SPDyaB
 SriygcucNp3iZ0aGMHnW/GBIvm1clcZVAW1a+bk0rOCwCWoMGYiypyeGKJ527e6L+Xpih0+aMqa
 u92uXPgtJnTI+j7RbHFaqgOsLwFglhcOpIfni9dBPA5NjdqqqkbkuIGW0GfwSkNnYBOpefDarwW
 MMtnVbUaxAw
X-Received: by 2002:a05:6512:33cc:b0:5c1:4e90:27d0 with SMTP id
 2adb3069b0e04-5c5161129b8mr1983278e87.66.1797266575474; Mon, 14 Dec 2026
 08:42:55 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v3-2-27bdb51dc5af@gmail.com>
 <SN7PR12MB8769562AE73A95BB07D48E88F7502@SN7PR12MB8769.namprd12.prod.outlook.com>
In-Reply-To: <SN7PR12MB8769562AE73A95BB07D48E88F7502@SN7PR12MB8769.namprd12.prod.outlook.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 11:42:40 -0500
X-Gm-Features: Aa3M54rxHVhUZwjpKaPNSx6HQ2NioJ4leXp5TCEp9diMQaJrfsCWZSFtwjDjZAQ
Message-ID: <CAEdQ38FexfsNSivZP6PnCVTihnXTdh_T+ORCmECQ6ezYDDipSg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] drm/amdgpu: don't unmap legacy queues through MES
 during reset
To: "Deucher, Alexander" <Alexander.Deucher@amd.com>
Cc: "Koenig, Christian" <Christian.Koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 "Pelloux-Prayer, Pierre-Eric" <Pierre-eric.Pelloux-prayer@amd.com>, "Ma,
 Le" <Le.Ma@amd.com>, 
 "Lazar, Lijo" <Lijo.Lazar@amd.com>, "Xiao, Jack" <Jack.Xiao@amd.com>, 
 "Zhang, Hawking" <Hawking.Zhang@amd.com>, 
 "amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>, 
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 Jatin Kataria <jkataria@netflix.com>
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 11:05=E2=80=AFAM Deucher, Alexander
<Alexander.Deucher@amd.com> wrote:
> You can drop the enable_mes and check and else clause.  Gfx11 only suppor=
ts MES.  There is no legacy HWS/KIQ support.  Other than that, the patch lo=
oks good to me.

Thanks! I'll send a v4 with this fixed and a couple other fixes for
things the latest Sashiko review noted.
