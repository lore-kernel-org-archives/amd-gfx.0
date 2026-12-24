Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D17D606A31F
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=jCfCWBFD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE28810F310;
	Fri, 25 Dec 2026 09:34:15 +0000 (UTC)
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4E98210EA26
 for <amd-gfx@lists.freedesktop.org>; Thu, 24 Dec 2026 03:30:48 +0000 (UTC)
Received: by mail-dl1-f48.google.com with SMTP id
 a92af1059eb24-1b5d5fdefe2so1774923c88.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 23 Dec 2026 19:30:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798083047; cv=none;
 d=google.com; s=arc-20260327;
 b=NBpOieXebI1mL1MoCpcCDpcBReqdKTr//J+zPJPL2ELPK4uXMXX4x+3A4e8IEw8wE6
 o8xAsUSW83XPB5caIG5jKMpTtcWHYfMYCA/VlCepDxWBUA3Gbqk7zQF8SZl1CX68eOyV
 5GXQKKBspAy0+umLJa6QMJAd0YwKcNbGLLFMKTW3Rwm0gbviEtMocBGlrrGRGIn8Iu8r
 JiDn4YtN7NJADpek8Ed970oE4yEDXr/jefOQzKm0R7FIhGG+5Y9SBY6VVl86cyyJusz0
 XdDlkGLv3h6cHXbP6UueyoXyhlyr/YrA1fphxYD0iyqhXWvxAqI8xcBljjWZKHtDwyxl
 9HSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=/vo+DtdP1jXxqrJ42CVwAR1zPY4PldyFrWjocGVoeT4=;
 fh=q7csC6cKEuLc87s5mOjeNFvAMsN6tTnTdutJ45801dI=;
 b=JrV6T6XGugmN8+A9YJMKcgNNp1ICJTqrif0oeOcwURYGPAkhNMmeJZvtR4lLc+bt38
 b6XDZqZe1nZB1T3TMjZWRhQxCrz1vwQRTVRef1K2vvphRlKxpR0pfS8EwL+OLzNgUpqY
 WJ4rBG5FqbswNQEhNXzqec3nX02F0IdGSWxv2LMaVBRQWJj238OJT/MEnCLnSuZVGTDI
 rWkmD0nKAFmSZk6btjOPdnyvpkTY8LxH6ZemBqenG8NuzVpNRCndeF3S++f1AnF3AtZA
 Cqy/riqvhhs+oaSyXo3I8jtppbzwuivMJkkJgTdgwcGre1g07I3+ogePMjt71UN+yTRw
 m+1A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=0x0f.com; s=google; t=1798083047; x=1798687847; darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=/vo+DtdP1jXxqrJ42CVwAR1zPY4PldyFrWjocGVoeT4=;
 b=jCfCWBFDKGbj8xWyyXwlAYiJgEJUHUhjPnohXi7Fjq1qAn+1rvk/a83G1P4dWKOOEI
 fdd4PmrOgVJMQRZeG6IDjrYw4a/Un9UebsTEoP1SU1PjBKlZRdLHLBB9bLOwVcUTubwJ
 BiHrSCe2+ksanuwPqulzS8gyEEXSykZ/K+FgY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798083047; x=1798687847;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=/vo+DtdP1jXxqrJ42CVwAR1zPY4PldyFrWjocGVoeT4=;
 b=OAjD7M6QvKTJALGrtWWK3iDOq6ChyrPWm7Jnd4eTyu/nUvK1kMi0KvralFMf78mfqz
 BrH0VNhGbLqG353kpqbK8xR3cOWLCBfZiKfBw8qMSHzVN5E900C3ECbin66IlaNDIjmU
 CnCs1p8utAHQqsd7+N76gXmrs4X1rnGEFnvp5650LtinEpk8ir/ZI5mvpkqhlUqcKqac
 j3gWsH/OXY2/en8Gl1xsnkHdhRJjcIC6C6Z1fVLbsbD7pA1zDsFGNapXaNjEKOxdmaJt
 nQS+PI8uYWCXdIR8yriwbHK0PbN4nN9RK9T2nr3vhUNi7X10szSQ5eCEGRheCQLscecN
 geuw==
X-Forwarded-Encrypted: i=1;
 AL+hErG+7nkUqQZjJ4zDSZOEN0VGlq3clpZqQA5WQjyvHNYiuDQ/e+GKkHGYEBeFDLfJcs3OsUjhJanR@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFlXrTuVvmf4TDUDLbWxox90yKMLzQI7uP0nl1qkaa9T9BfYjOT
 2IKr7QSA/tun5AV6ERMvcG25v3G7d1uRm681VzZ72VM2vmZkbQq0mB/XRYqOQD5woeiZd3FiQTF
 OfQFnM2YvgyJOJe+tdgHzF+box5miO92iavnR19RZVg==
X-Gm-Gg: AZFdTZcJ8JvRXei6Lc2fJnZBdw7MxkLCFauN9vbyBNfAj8PEiGXOWVfvCF3GFuz7eqt
 QuI+HVS1KrI4UsHYVANebqtRti/A2RzN0OOSrmbFLUe6tJkjOhuTwO2F4V0wtLBO2TPkXu3yTAN
 h24gfWUqP9nfsntr0OGzWlrFLhvEDHSYDkvO27KQuCYsCHW+H7pEFbp/ic2u/srIGneoI7Tk+vD
 VqpucIS3KnJhnVCXC0SiUfpHM+m1eNRR8tVn7xkOLOaM506VcJJrwXMSJJV+6q9DhzlRpcsTRfn
 oeDhraALnkzCdexQJoT4dzWhdii9t/XFU5gdj8B8cfj7r7n6hq2y+HRa4J3DhhSWFt5JEZaQz/q
 qMZlg00FwZ4RbHytXMZUZl54TRahOGxkN2qcVnBVPk0p8g1Kwmlx/sGIpJUGmgI5woJNT+jLiji
 LTosDGOAvJHtWpL1Tr
X-Received: by 2002:a05:7023:c9c6:20b0:1ba:5489:6067 with SMTP id
 a92af1059eb24-1c9b96c89b9mr6520170c88.31.1798083047310; Wed, 23 Dec 2026
 19:30:47 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
 <20261222-b4-radeon-fixes-v1-2-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-2-874970a1e56d@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 24 Dec 2026 12:30:35 +0900
X-Gm-Features: Aa3M54pBgEO485XkjA4z_MutQntoz9e29DPvmaKoWLvsUb2tsz8rnfNhg6TV9aE
Message-ID: <CAFr9PXnxzeXJLY1BeN6YNJSiueYm0_gbJ_CbwJ8cyGWj0maaJg@mail.gmail.com>
Subject: Re: [PATCH 2/5] drm/radeon: byte-swap the CP read pointer writeback
 on big-endian
To: Matt Turner <mattst88@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Dave Airlie <airlied@redhat.com>, 
 Wu Hoi Pok <wuhoipok@gmail.com>, Thomas Zimmermann <tzimmermann@suse.de>,
 amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:34:04 +0000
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matt,

On Wed, 23 Dec 2026 at 05:20, Matt Turner <mattst88@gmail.com> wrote:
> Seen on an RV730 in an HP C8000 (parisc), loaded with radeon.agpmode=-1
> so that writeback is enabled, where debugfs radeon_ring_gfx showed
> "rptr: 0x60000000". PCIe cards on big-endian hosts hit this by default.

I tested this on my Amiga 4000 with HD2400 (rv610). The bug doesn't
cause any issues right now running some test programs like an
accelerated GLQuake build but that's probably because the CPU isn't
fast enough to push the GPU hard enough. I confirmed rptr is wrong in
debugfs though.

There seems to be an issue with new sparse warnings but as far as "the
patch seems to work and doesn't regress another BE machine":

Tested-by: Daniel Palmer <daniel@thingy.jp> # rv610 on m68k
