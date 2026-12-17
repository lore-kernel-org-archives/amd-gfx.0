Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE32606A32F
	for <amd-gfx@archiver.kernel.org>; Fri, 18 Dec 2026 09:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zee3MDtR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D99E31134E1;
	Fri, 18 Dec 2026 09:09:12 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C5E1113462
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 22:38:50 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4ec2f1f8ebcso804927f8f.1
 for <amd-gfx@lists.freedesktop.org>; Thu, 17 Dec 2026 14:38:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797547129; x=1798151929; darn=lists.freedesktop.org;
 h=to:cc:date:message-id:subject:mime-version
 :content-transfer-encoding:content-type:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GEVWVfKja4ppNRGksc3hOtHTHbqXoD7APkgmKLryOoQ=;
 b=zee3MDtRAk7s5n6AxMFrGqpXC8m7fLOhPNDAVjkoPJP0xtvNVgNP/Wow7IlvFxqeUy
 8l1SHv9cAIHYVKoj6NgLQkDMJx8PDPyKSZQ6p8IlaTX5DCkAsEasYfwhLrIhy1Tm1q1z
 NPmN1EHKezCKSw49vd02rb5nfK5ctzSgPsYG6zKti+dE4zYen8mDUf9h6S4HTZx8m7MT
 /iI5NG/JaRmiKPxFaSZYsgVm5elIyHsKg7Cx0CKycFaMDZtv1kl3DAc33bjt+TjOmxC4
 i8RNGkHcq4Rs5+eEZ9ynMvn/oHBKww0sv7voPm+uZGUChwGMm+Umnna4WQ6j7nbZ9djb
 tvEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797547129; x=1798151929;
 h=to:cc:date:message-id:subject:mime-version
 :content-transfer-encoding:content-type:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=GEVWVfKja4ppNRGksc3hOtHTHbqXoD7APkgmKLryOoQ=;
 b=2SUKQWg3BcZdnwgyUd2f9+jFPm2DziLwJ5XBBuEPkyH63LuOz0spESomQTPVVZQY9p
 4A4g5HagegTxePtLgWWBOwCwjQpwrpIR3jnq2+ZCcNwQyOlQb39/CtvxuLmgebMhwu/k
 7Ks1MghguA2bledmksEFQF9oQzoFpDyqAkUU+uizAyTgweAsdss+8II2ajGWNsGS+m+f
 rVwQIZWRaGhaVCLPqhU5A+0I4BXG5rmc+Z7tFlmKBwhan6aONGNZALH3+b07dPy5uTtr
 Aezl61NNIgXTIlwAJiNr7Gvxb8h5JG/T0KeIxnsZqoJBo3dTjTt34gNckzFViO/bgN/P
 w1NA==
X-Gm-Message-State: AB4q+uG68OjmykIKmndosa1IWlR2w3L1Qj8/rJmRrP3/wQeAYhvYsnT2
 u01E/hsTH/8Lq9dG2Egy3cZrRyTA1Qhj0QBmRqSBkdIR7HDlkskiJ5xYMWEDNQ==
X-Gm-Gg: AZFdTZfT165E4pXz3KwcWOfdFs6R1SSqPRZ889VqHmF774mUl02Z3RpvBfED+WYK4Xh
 48qMuP6mFfpd8/yRWPHBXrieEbgOgRNhpQUTOYK2+LAjiTocEt4QqFPMjYdfHeMmgle/3uNROCt
 XvGRI9NZxclhTSECbHYSDmjYrPsflAHAv4XhY9QT4L9LcipjRpLIZ2r4zxcHp+6HiN92wkXjpyL
 rzVj0rA3ZfQmZoqC4RsEx/i+t2SNTCVYaVVBZne8sp+J3bG+2GR5X64BSRhtNNRHtnhdmgEaBxJ
 rbATW2luwV9x+fH6ewCF74rdNeAtkmn5KnAG9WMluWtxHCZkl4d7COUSmYODDViEWfbAVrWP+/I
 JXasab+KwPnBFSqepiZeMAo6GOU5P1sgLNSNQQkJDmmQuKR6PifYbf6aeLG3G40JCkq+JIWUTLQ
 FjQzc2h8FTtl/V20E8ts4a8kD57qzBG+Bb9wRoAP4gE5NhQJgzv77zr0XQVALgemXmWy2JPCaWk
 q4em5OKAweOv8ODrc4nf7/66m9Bf6H4/uiRz5KqSNopuniR8KUG21fiVO+gKcN/wgUiB1wmtnMy
 JhgHHoIB4Q/OmEfd1rw7/Pz7cmw46LBDD8vI8Z4nBnl2AFFBl9X1FvZfj4f2W7iWqkEDZetMVj7
 bFEnwIZqRHhNmg1FDg85fiOCqlfrazmEC
X-Received: by 2002:a05:600c:1989:b0:4bd:92fa:2589 with SMTP id
 5b1f17b1804b1-4bda5ee16a0mr1619005e9.3.1797547128448; 
 Thu, 17 Dec 2026 14:38:48 -0800 (PST)
Received: from smtpclient.apple (netacc-gpn-5-113-179.pool.yettel.hu.
 [84.225.113.179]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bfb8a17sm208893315e9.5.2026.12.17.14.38.47
 (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
 Thu, 17 Dec 2026 14:38:48 -0800 (PST)
From: werdy27 <werdy77@gmail.com>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v2] drm/amdgpu/gfx9: deactivate all compute HQDs before
 MODE2 on APUs
Message-Id: <072EB76F-2211-4B08-8646-AFD84CD81CA8@gmail.com>
Date: Thu, 17 Dec 2026 23:38:37 +0100
Cc: caberliner@gmail.com,
 stable@vger.kernel.org
To: amd-gfx@lists.freedesktop.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested-on box (second data point for the same defect):

  AMD Ryzen 7 5825U (Barcelo), pci 1002:15E7, gfx_v9_0 + smu_v12_0, 8 =
CUs, 512M VRAM + ~10G GTT
  Alpine linux-lts 6.18.68-0-lts (has c3988a7ad479 KCQ fix, not this =
patch)

Symptom without the patch, after a MODE2 reset: the next HIP/KFD queue
create or program hangs with "qcm fence wait loop timeout expired" and
"DQM create queue type 0 failed. ret -62", repeating until reboot.
With the patch applied (out-of-tree build of 851fb23c38be) the reset
completes and KFD keeps working.

--=20
Zoltan Kovacs=
