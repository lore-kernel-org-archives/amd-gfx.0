Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23696606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 15:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FShx6C5O
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA4C710E0D5;
	Tue, 29 Dec 2026 15:23:06 +0000 (UTC)
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com
 [209.85.210.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A51C110E0D5
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 15:23:00 +0000 (UTC)
Received: by mail-ot1-f53.google.com with SMTP id
 46e09a7af769-866681814aeso1399401a34.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 07:23:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798557779; cv=none;
 d=google.com; s=arc-20260327;
 b=Rv4DyBHUzRWD8m1regs34wEyQtfNeg+UQgh2ogj2OeuKHQVcSiJv0kRjiXsUTIBw9L
 iufUo/J8+BWKGUCZGi+Y/yhjwQ/QPovtdTruh8cKpANBr5PfR5TWl6QgLRmZhFBunocL
 BAIDhhM4nJI0/YAriIsl0CpacQWJH7jPlJwIhmiCA5C2LcMSxX0sF4Lno27FJhf8t6zX
 IZGP5/9Pq7MyEWVTCRqBH/eYJCgLPCfZOeRhx/zLQCCucfc/12uXgZD3xf1gHvNhPljP
 DWN9QWfkd9tciPzrZhBugiSvsS5+L/fRTAcLNHCNiEfsbXA2ZVpxT19TsVctyynwdRrQ
 o9ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=SFvfzlKXNxp6EwZUxb/E4rAeWvGcTJo9SxP89gfDQcQ=;
 fh=abtODK45wZqB48ZWKcMaHmtcgb3eO6isDG3LLoHnHMI=;
 b=Ypck1Ic1O/kqoZypNBU8N4rn1lpU1DYdNAqPFVNthj507gZ5IqxXkcDgHQI47qxhhn
 XitF6oi0CFoJJqRPNInyfxqSG0rx4UGsoqIuFBVHWGGdWJ55mYnURLHeA0zXVyou7TCZ
 4L+8uh7KT2cKM/qYwJaFfbyYn517U/KlVfOD4nlfCFGDWmBNrv0txqXNyof19j/tSSKK
 /GCWBmDXYS1dg3VJ4gfIjQqQ2hVsLPtNWPMzS0gIRqBgJRs7oS2LUQqH36F0y5RA1Kp1
 GREUcZeBK7RBX1OnXIapdAgQifnkGfdEJVA4FxvCeFpYbTkeQM/PLMPYAGA5xuNQje48
 3b7g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798557779; x=1799162579; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=SFvfzlKXNxp6EwZUxb/E4rAeWvGcTJo9SxP89gfDQcQ=;
 b=FShx6C5ODdZM99ACchpBkkj9FY5KLY/cpj/HkmpTxObSWLXb2bSpKP01J3NslEpzor
 +8KV4ehGScsKrjY/l8wxMthhtYMxgLuTaBb4BeXiNl7tPcIBLHOcWYTS6fYN6YiciYka
 AKF4SaAkg4PQXRwCDjkKYF7k1IrdhyuVuQmNJrhJV53bcgxRdW5FXOlwN2Sw/gIMEOG0
 whmxjkB/cEt5ee3Mx0wqHvhauhv4+8E6xh1Z6Clz9XwGvnRWUbh5k+S0nYIwDTJtg+VJ
 x3t2ptZF1+YCrXshX86VITR2TR3Ug7LtSvuIJKtDdNZU5oNm+jLnI/hvMuAd+Yeg4lwC
 7a4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798557779; x=1799162579;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SFvfzlKXNxp6EwZUxb/E4rAeWvGcTJo9SxP89gfDQcQ=;
 b=pPk7jGO//DR4x/3BGffFRrnoT1j6DkmpHk+J8vxcSKAcSR4VU+bUq/oqbFibMwSUXb
 /mlEFusH8vgZRsfmFgPGYjaa9fHw1NfmWNeX34EDlvdzEUN7wLZ//qhNqH3KJuD8EPXM
 MGIXliMKw1XbowgHF+/xwjx9XqRodk8qn23Y6OuHdv/nMhm2dqHGKFBjuPIu2dIsglIi
 mlXtKkcJi81wE3YseNWTge/blK2Q7Z7rSZnYnPrL8tXXW6gF1AfI1BNt/5mlVG/dn5/r
 TSIGnseHJjvlJtSuzlRpzaj1dMkOgC3Z0FGsOBxBthgiVqvt9Us3XiPg40EMoFRkJ4w/
 VK0g==
X-Forwarded-Encrypted: i=1;
 AL+hErFnWRkg9fK45Mjys692fXIYHd4GWxCibqG8BulBhrX/zGYdZae5yZ60cIzYEN+tCxrCIOHsAMOa@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGqJP45ik261tv9vI1j3NLt+j5borpLJqbaFej/KSUmyBE4+t5R
 LDlM6+uDKshRbOuMJ4eAdxpN7oD5P4pBFKA0RUKmwwFf8AQu2KMNcdQXCAPE2cJvp9TdJTY/32z
 COQ9JJ/KVSSGCVJsehjaNvkFiaK0QC2o=
X-Gm-Gg: AZFdTZdgVt7kP1/PEmz83JNbxZL/EW/Ot4mBTBqEKF0vcwUk7NHJJzG49e98DtjBgt7
 MNVjAF54XYho9OPUXyMUwxM/54/EwUq6sNe+XF4iH2w1OqkYgoV5AQSuBrdJw26yVZlg8B9ZV8b
 w3Ov4qGFCHI3mDk+i8XEMMtnq1LxUoVUN1nP+V6rSVhC28qvlgRDrbM8zjme7+4iPtWlfGNEq+4
 pLDSTWygrkBGih5Al4wbgQT8q5FRz8+Zlg1XdydYp7mg/DwN6kgnz+ykSvVg0Laf1b+WDXVe/fh
 G/DE4VuMR91lIdaRryVeIOiLYPeSo4JwlrZDL+n3YAhncoOpUOsu7BaW3EJMfOxGs+7FpScHLND
 nVwCz3XGvLG9FrzTpGZMbcupZT3xBUatGUT17bHoVrNdloHdpLMO7VceiSy0H5SRn+wHLv7y7i6
 M2DQWLP9H0Yg4lTxm9WjiwY2bfJXFmEzlbXjm0+nBwRec1nz1ROc13XTfcSKNYIDbxD6twWB7de
 29mdPVj
X-Received: by 2002:a05:6830:a1d4:10b0:866:68a1:dd2b with SMTP id
 46e09a7af769-86683f6bea7mr21133334a34.1.1798557779410; Tue, 29 Dec 2026
 07:22:59 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261228-fdo-6368-v1-1-0a6e5da79842@kernel.org>
In-Reply-To: <20261228-fdo-6368-v1-1-0a6e5da79842@kernel.org>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 29 Dec 2026 10:22:47 -0500
X-Gm-Features: Aa3M54o8n8yyWYcxAvntnRh1WuI-d1_rma9iF2vpIRo9q1FaKR-k72el7tJYk8s
Message-ID: <CADnq5_PenhAZ4rTrHV=0gwTXcqJOJCcwggay5o_o9Lw1BDWu2A@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: Add PCIe Gen 6 speed recognition
To: Mario Limonciello <superm1@kernel.org>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Kenneth Feng <kenneth.feng@amd.com>, amd-gfx@lists.freedesktop.org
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 10:46=E2=80=AFAM Mario Limonciello <superm1@kernel.=
org> wrote:
>
> When an AMD GPU is attached to a PCIe 6.0 root port (such as QEMU's
> pcie-root-port advertising 64.0 GT/s), amdgpu_device_get_pcie_info()
> fails to match PCIE_SPEED_64_0GT in its exact equality chain up to
> PCIE_SPEED_32_0GT and falls back to CAIL_PCIE_LINK_SPEED_SUPPORT_GEN1.
>
> Add CAIL_PCIE_LINK_SPEED_SUPPORT_GEN6 and
> CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN6 flags and handle PCIE_SPEED_64_0GT
> in amdgpu_device_get_pcie_info(). Use >=3D threshold checks (after handli=
ng
> PCI_SPEED_UNKNOWN) so future higher enum pci_bus_speed values also set
> all supported lower gens instead of falling back to Gen 1.
>
> Also handle Gen 6 in the KFD PCIe bandwidth calculation and swsmu
> helpers so platforms advertising Gen 6 report accurate capabilities
> instead of zero or invalid indices.
>
> Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/6368
> Signed-off-by: Mario Limonciello <superm1@kernel.org>

Reviewed-by: Alex Deucher <alexander.deucher@amd.com>

> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c |  3 ++
>  drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 63 +++++++++++-------------=
------
>  drivers/gpu/drm/amd/include/amd_pcie.h     |  2 +
>  drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c  |  6 ++-
>  drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c     |  2 +-
>  5 files changed, 32 insertions(+), 44 deletions(-)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_amdkfd.c
> index 816d8817f0b2f..821d9f2ae4625 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
> @@ -680,6 +680,9 @@ int amdgpu_amdkfd_get_pcie_bandwidth_mbytes(struct am=
dgpu_device *adev, bool is_
>         case CAIL_PCIE_LINK_SPEED_SUPPORT_GEN5:
>                 gen_speed_mbits_factor =3D 32000;
>                 break;
> +       case CAIL_PCIE_LINK_SPEED_SUPPORT_GEN6:
> +               gen_speed_mbits_factor =3D 64000;
> +               break;
>         }
>
>         return (num_lanes_factor * gen_speed_mbits_factor)/BITS_PER_BYTE;
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index d7640da9f6de0..8e62c58c46f4c 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -5961,53 +5961,34 @@ static void amdgpu_device_get_pcie_info(struct am=
dgpu_device *adev)
>                                                   CAIL_ASIC_PCIE_LINK_SPE=
ED_SUPPORT_GEN2 |
>                                                   CAIL_ASIC_PCIE_LINK_SPE=
ED_SUPPORT_GEN3);
>                 } else {
> -                       if (speed_cap =3D=3D PCIE_SPEED_32_0GT)
> -                               adev->pm.pcie_gen_mask |=3D (CAIL_ASIC_PC=
IE_LINK_SPEED_SUPPORT_GEN1 |
> -                                                         CAIL_ASIC_PCIE_=
LINK_SPEED_SUPPORT_GEN2 |
> -                                                         CAIL_ASIC_PCIE_=
LINK_SPEED_SUPPORT_GEN3 |
> -                                                         CAIL_ASIC_PCIE_=
LINK_SPEED_SUPPORT_GEN4 |
> -                                                         CAIL_ASIC_PCIE_=
LINK_SPEED_SUPPORT_GEN5);
> -                       else if (speed_cap =3D=3D PCIE_SPEED_16_0GT)
> -                               adev->pm.pcie_gen_mask |=3D (CAIL_ASIC_PC=
IE_LINK_SPEED_SUPPORT_GEN1 |
> -                                                         CAIL_ASIC_PCIE_=
LINK_SPEED_SUPPORT_GEN2 |
> -                                                         CAIL_ASIC_PCIE_=
LINK_SPEED_SUPPORT_GEN3 |
> -                                                         CAIL_ASIC_PCIE_=
LINK_SPEED_SUPPORT_GEN4);
> -                       else if (speed_cap =3D=3D PCIE_SPEED_8_0GT)
> -                               adev->pm.pcie_gen_mask |=3D (CAIL_ASIC_PC=
IE_LINK_SPEED_SUPPORT_GEN1 |
> -                                                         CAIL_ASIC_PCIE_=
LINK_SPEED_SUPPORT_GEN2 |
> -                                                         CAIL_ASIC_PCIE_=
LINK_SPEED_SUPPORT_GEN3);
> -                       else if (speed_cap =3D=3D PCIE_SPEED_5_0GT)
> -                               adev->pm.pcie_gen_mask |=3D (CAIL_ASIC_PC=
IE_LINK_SPEED_SUPPORT_GEN1 |
> -                                                         CAIL_ASIC_PCIE_=
LINK_SPEED_SUPPORT_GEN2);
> -                       else
> -                               adev->pm.pcie_gen_mask |=3D CAIL_ASIC_PCI=
E_LINK_SPEED_SUPPORT_GEN1;
> +                       if (speed_cap >=3D PCIE_SPEED_64_0GT)
> +                               adev->pm.pcie_gen_mask |=3D CAIL_ASIC_PCI=
E_LINK_SPEED_SUPPORT_GEN6;
> +                       if (speed_cap >=3D PCIE_SPEED_32_0GT)
> +                               adev->pm.pcie_gen_mask |=3D CAIL_ASIC_PCI=
E_LINK_SPEED_SUPPORT_GEN5;
> +                       if (speed_cap >=3D PCIE_SPEED_16_0GT)
> +                               adev->pm.pcie_gen_mask |=3D CAIL_ASIC_PCI=
E_LINK_SPEED_SUPPORT_GEN4;
> +                       if (speed_cap >=3D PCIE_SPEED_8_0GT)
> +                               adev->pm.pcie_gen_mask |=3D CAIL_ASIC_PCI=
E_LINK_SPEED_SUPPORT_GEN3;
> +                       if (speed_cap >=3D PCIE_SPEED_5_0GT)
> +                               adev->pm.pcie_gen_mask |=3D CAIL_ASIC_PCI=
E_LINK_SPEED_SUPPORT_GEN2;
> +                       adev->pm.pcie_gen_mask |=3D CAIL_ASIC_PCIE_LINK_S=
PEED_SUPPORT_GEN1;
>                 }
>                 /* platform caps */
>                 if (platform_speed_cap =3D=3D PCI_SPEED_UNKNOWN) {
>                         adev->pm.pcie_gen_mask |=3D (CAIL_PCIE_LINK_SPEED=
_SUPPORT_GEN1 |
>                                                    CAIL_PCIE_LINK_SPEED_S=
UPPORT_GEN2);
>                 } else {
> -                       if (platform_speed_cap =3D=3D PCIE_SPEED_32_0GT)
> -                               adev->pm.pcie_gen_mask |=3D (CAIL_PCIE_LI=
NK_SPEED_SUPPORT_GEN1 |
> -                                                          CAIL_PCIE_LINK=
_SPEED_SUPPORT_GEN2 |
> -                                                          CAIL_PCIE_LINK=
_SPEED_SUPPORT_GEN3 |
> -                                                          CAIL_PCIE_LINK=
_SPEED_SUPPORT_GEN4 |
> -                                                          CAIL_PCIE_LINK=
_SPEED_SUPPORT_GEN5);
> -                       else if (platform_speed_cap =3D=3D PCIE_SPEED_16_=
0GT)
> -                               adev->pm.pcie_gen_mask |=3D (CAIL_PCIE_LI=
NK_SPEED_SUPPORT_GEN1 |
> -                                                          CAIL_PCIE_LINK=
_SPEED_SUPPORT_GEN2 |
> -                                                          CAIL_PCIE_LINK=
_SPEED_SUPPORT_GEN3 |
> -                                                          CAIL_PCIE_LINK=
_SPEED_SUPPORT_GEN4);
> -                       else if (platform_speed_cap =3D=3D PCIE_SPEED_8_0=
GT)
> -                               adev->pm.pcie_gen_mask |=3D (CAIL_PCIE_LI=
NK_SPEED_SUPPORT_GEN1 |
> -                                                          CAIL_PCIE_LINK=
_SPEED_SUPPORT_GEN2 |
> -                                                          CAIL_PCIE_LINK=
_SPEED_SUPPORT_GEN3);
> -                       else if (platform_speed_cap =3D=3D PCIE_SPEED_5_0=
GT)
> -                               adev->pm.pcie_gen_mask |=3D (CAIL_PCIE_LI=
NK_SPEED_SUPPORT_GEN1 |
> -                                                          CAIL_PCIE_LINK=
_SPEED_SUPPORT_GEN2);
> -                       else
> -                               adev->pm.pcie_gen_mask |=3D CAIL_PCIE_LIN=
K_SPEED_SUPPORT_GEN1;
> -
> +                       if (platform_speed_cap >=3D PCIE_SPEED_64_0GT)
> +                               adev->pm.pcie_gen_mask |=3D CAIL_PCIE_LIN=
K_SPEED_SUPPORT_GEN6;
> +                       if (platform_speed_cap >=3D PCIE_SPEED_32_0GT)
> +                               adev->pm.pcie_gen_mask |=3D CAIL_PCIE_LIN=
K_SPEED_SUPPORT_GEN5;
> +                       if (platform_speed_cap >=3D PCIE_SPEED_16_0GT)
> +                               adev->pm.pcie_gen_mask |=3D CAIL_PCIE_LIN=
K_SPEED_SUPPORT_GEN4;
> +                       if (platform_speed_cap >=3D PCIE_SPEED_8_0GT)
> +                               adev->pm.pcie_gen_mask |=3D CAIL_PCIE_LIN=
K_SPEED_SUPPORT_GEN3;
> +                       if (platform_speed_cap >=3D PCIE_SPEED_5_0GT)
> +                               adev->pm.pcie_gen_mask |=3D CAIL_PCIE_LIN=
K_SPEED_SUPPORT_GEN2;
> +                       adev->pm.pcie_gen_mask |=3D CAIL_PCIE_LINK_SPEED_=
SUPPORT_GEN1;
>                 }
>         }
>         if (adev->pm.pcie_mlw_mask =3D=3D 0) {
> diff --git a/drivers/gpu/drm/amd/include/amd_pcie.h b/drivers/gpu/drm/amd=
/include/amd_pcie.h
> index a08611cb80411..f0fb1cf5198fe 100644
> --- a/drivers/gpu/drm/amd/include/amd_pcie.h
> +++ b/drivers/gpu/drm/amd/include/amd_pcie.h
> @@ -29,6 +29,7 @@
>  #define CAIL_PCIE_LINK_SPEED_SUPPORT_GEN3        0x00040000
>  #define CAIL_PCIE_LINK_SPEED_SUPPORT_GEN4        0x00080000
>  #define CAIL_PCIE_LINK_SPEED_SUPPORT_GEN5        0x00100000
> +#define CAIL_PCIE_LINK_SPEED_SUPPORT_GEN6        0x00200000
>  #define CAIL_PCIE_LINK_SPEED_SUPPORT_MASK        0xFFFF0000
>  #define CAIL_PCIE_LINK_SPEED_SUPPORT_SHIFT       16
>
> @@ -38,6 +39,7 @@
>  #define CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN3   0x00000004
>  #define CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN4   0x00000008
>  #define CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN5   0x00000010
> +#define CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_GEN6   0x00000020
>  #define CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_MASK   0x0000FFFF
>  #define CAIL_ASIC_PCIE_LINK_SPEED_SUPPORT_SHIFT  0
>
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c b/drivers/gpu/drm/=
amd/pm/swsmu/amdgpu_smu.c
> index 683862ba82d44..2bc51afce77a9 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/amdgpu_smu.c
> @@ -1823,7 +1823,9 @@ static int smu_smc_hw_setup(struct smu_context *smu=
)
>                 }
>         }
>
> -       if (adev->pm.pcie_gen_mask & CAIL_PCIE_LINK_SPEED_SUPPORT_GEN5)
> +       if (adev->pm.pcie_gen_mask & CAIL_PCIE_LINK_SPEED_SUPPORT_GEN6)
> +               pcie_gen =3D 5;
> +       else if (adev->pm.pcie_gen_mask & CAIL_PCIE_LINK_SPEED_SUPPORT_GE=
N5)
>                 pcie_gen =3D 4;
>         else if (adev->pm.pcie_gen_mask & CAIL_PCIE_LINK_SPEED_SUPPORT_GE=
N4)
>                 pcie_gen =3D 3;
> @@ -1835,7 +1837,7 @@ static int smu_smc_hw_setup(struct smu_context *smu=
)
>                 pcie_gen =3D 0;
>
>         /* Bit 31:16: LCLK DPM level. 0 is DPM0, and 1 is DPM1
> -        * Bit 15:8:  PCIE GEN, 0 to 3 corresponds to GEN1 to GEN4
> +        * Bit 15:8:  PCIE GEN, 0 to 5 corresponds to GEN1 to GEN6
>          * Bit 7:0:   PCIE lane width, 1 to 7 corresponds is x1 to x32
>          */
>         if (adev->pm.pcie_mlw_mask & CAIL_PCIE_LINK_WIDTH_SUPPORT_X32)
> diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c b/drivers/gpu/drm/amd=
/pm/swsmu/smu_cmn.c
> index 2bd3ea17e7897..7871b4fac89f0 100644
> --- a/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c
> +++ b/drivers/gpu/drm/amd/pm/swsmu/smu_cmn.c
> @@ -1500,7 +1500,7 @@ int smu_cmn_dpm_pcie_gen_idx(int gen)
>         int ret;
>
>         switch (gen) {
> -       case 1 ... 5:
> +       case 1 ... 6:
>                 ret =3D gen - 1;
>                 break;
>         default:
>
> ---
> base-commit: 75a5e1b6b3661c3f946885d01eebeb6b031035ef
> change-id: 20261228-fdo-6368-bf45ef332057
>
> Best regards,
> --
> Mario Limonciello <superm1@kernel.org>
>
