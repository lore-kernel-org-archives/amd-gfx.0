Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A50606A31A
	for <amd-gfx@archiver.kernel.org>; Sun, 20 Dec 2026 11:05:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7lXFJiS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA7D610E75B;
	Sun, 20 Dec 2026 11:04:35 +0000 (UTC)
Received: from mail-wr2-f10.google.com (mail-wr2-f10.google.com
 [74.125.225.74])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E84C10EC15
 for <amd-gfx@lists.freedesktop.org>; Sat, 19 Dec 2026 17:51:13 +0000 (UTC)
Received: by mail-wr2-f10.google.com with SMTP id
 ffacd0b85a97d-4eb3903572dso757507f8f.1
 for <amd-gfx@lists.freedesktop.org>; Sat, 19 Dec 2026 09:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797702672; x=1798307472; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=dTl4BhmcuoGrZ3IkwwyDk67hpRi3iCoxGcKBoTFMb6Y=;
 b=l7lXFJiSJPcGOVr4HZZ8KVFZBF+ykF1i2tuv2cpBdrl8qFR4eRev7TuOr/rlxsDnaB
 5s18lwLlaOfDo5nk3aOOkQ8M0P1x60QeIi1OJME8eVmmx/clVfCk965TdLyL6TltWJUe
 B4Cg1LxoFL0+gVWSqnjeqCw4VdECnBH8A8OSDhWpBNMT5guTFTIdetnc9z8DsQn1P+LZ
 u3ueJOJalCf92v7BN0BLgeTOWs4Mh1QVmHteabIxKTCqvazX+kIs4C2K+NaFgTJVsGoh
 2z08Mv6DX3MEmLzBpYcw6F8pYrUUAyz8BdkYPSHB60pXQjIZfPN2nXmmzAWzSTloZzoF
 BD4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797702672; x=1798307472;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dTl4BhmcuoGrZ3IkwwyDk67hpRi3iCoxGcKBoTFMb6Y=;
 b=tzcVZ2tpzRtmpFv4nqIAdcdRVgJlyQhnfkEERH8AgHNQngnhKkvtSE9a+RRHbp9GIr
 O8ClM86Dqacn39sjJjfOax2ogpibugN1T7cgcKcVhukyCSdrlW6lnPYqOb6Q/TxTiw+h
 ORPoN7SlzNJXQFDVanzZlQdCBOElm6/LU1fLOylCFKeNxnA113cxA6bTRmPmjex8UxAr
 Xu9EdarjKVn0hzHw/PHX73G6w+kag6WolWINFSKWU3QiFD9D1b/XI+2MFoVuH/fs5ZXg
 iPg9dz8/n2DS1UZEVClmGXlhiQXqKy2BUtl6PNggWz3VEyXmpSu8rXA2O00a4ljjRnh6
 tmYw==
X-Forwarded-Encrypted: i=1;
 AL+hErFIADPooGcFCRQMHULy6LQbnw7d70t3w5+Hzd533MHRdypFqEsJMRbvVPt911xzLPpc5MQwJHJZ@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGe+3si/5yPhNm4YTGN3dYKQgPAkk60oSNHUkB+gF4pBSs9CH0k
 AT6rCF+cg9fRoi8nIzhzkiJtD1MxBJapRMq6vxDMePBa1VlBBT+gCVeV
X-Gm-Gg: AZFdTZfT4Sx19cI/2QkoobuUtAMLaQtrs1K6kpqSNtEzXIs4ovP2O6CxjkcmrcavWcf
 ooLZK0CbkcwrIaIE0eV5chXcfgaOGG92FUipYHHwWeGxGrOdr4WCc8JWjUA9tSNOG10MnlSEEIs
 YE/zVrCqbaKLJWX/gPvouGEh8VWwrh3NLq/3MaFuaWmKhD8lQHOqip9YbvypwmbFZU2tDqZKK7o
 4M3d7wfsL0RJ9QKCDJ1W/n7F5d8mM2HwkOwbUAuVhF5fuE7x97fr/WO4UJQnjCRzdndCz8k4tA2
 igeqTQp5ITgwYDc1vidZq6qP2eDCeyY9/HIeAtr/oXizvU5Pf/uRFSP9Kz5arhDWqgODUFc+8ew
 S7vXyog6vrIAekUDw6zlIDuexKttQvJeBDNa9Zhk074XUsXGQgGZbDjZtnCyoKMsQ63uzB8ok3f
 rG2+PB2cUEUAz1XOwlcqVVCocFsm5HtjK/xJg/+jT+ST0/Mo5ZR5nWSqkv3ObvTaNQsdPV83U6u
 PXlQLvkX1pRFwAPTEq9Z1KHf0b4Hw9oddPodm3PULS1xwl1PFp7riyyC8EY3L/3JSA+lNSYOjoY
 16VOTrrgAU0pgMMWV3/Ra8Q9vTG6O8rp2At0r8bO7MyVvYVgR1KfBdjgVg==
X-Received: by 2002:a05:600c:470a:b0:4bc:3081:996 with SMTP id
 5b1f17b1804b1-4bdb28b5c14mr39403105e9.25.1797702671736; 
 Sat, 19 Dec 2026 09:51:11 -0800 (PST)
Received: from [192.168.1.11] ([31.94.22.200])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2f95dcsm84637525e9.7.2026.12.19.09.51.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sat, 19 Dec 2026 09:51:11 -0800 (PST)
Message-ID: <b8af5c86-09e4-4d00-a48d-2955922d13a8@gmail.com>
Date: Sat, 19 Dec 2026 17:51:09 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 0/3] drm/amd: Enable 2x1 tiled display support on Apple
 Intel Retina iMacs (S3 resume leaves the secondary tile unlatched)
To: Garrett Mesmer <dev@garrettmesmer.com>, alexander.deucher@amd.com
Cc: airlied@gmail.com, amd-gfx@lists.freedesktop.org,
 christian.koenig@amd.com, dri-devel@lists.freedesktop.org,
 harry.wentland@amd.com, linux-kernel@vger.kernel.org,
 mario.limonciello@amd.com, simona@ffwll.ch, siqueira@igalia.com,
 sunpeng.li@amd.com
References: <20261214001317.461407-1-dev@garrettmesmer.com>
 <20261216031021.444381-1-dev@garrettmesmer.com>
Content-Language: en-US
From: Richard Lane <richardlanedev@gmail.com>
In-Reply-To: <20261216031021.444381-1-dev@garrettmesmer.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Garrett,

I couldn't reproduce your S3 resume problem in Ubuntu (auto-suspend, confirmed
[deep] sleep) on an Apple iMac 17,1 (same as yours except with a M395x GPU).
I don't think this is due to the DCE 6/DCE 10 difference. I think you are
triggering suspend from the terminal as when I use
echo mem | sudo tee /sys/power/state to suspend I can reproduce your problem.
However the normal user behaviour of allowing Ubuntu to automatically suspend,
or selecting suspend from Quick Settings brings up both tiles correctly on wake.

I think your patch should be considered as a follow up to support desktops
/compositors that don't DPMS-off monitors before suspend. Also as you note,
currently there aren't any desktops other than Gnome that support tiled
displays. 

Richard

On 16/12/2026 03:10, Garrett Mesmer wrote:
> Hi Richard and Alex,
> 
> Following up on my report, I have now tested on mainline. The S3 resume
> problem reproduces on mainline without my change, and goes away with it.
> 
> I built on the latest mainline commit at the time of writing (0c96cc29d540
> (7.4.0-rc7)) plus v5 1/3-3/3, which applied without conflicts. Kernel
> config taken from Ubuntu 26.04's.
> 
> Without my change, the first S3 resume left the panel stretched. 0x4F1
> reads 0 on the root link and the secondary's AUX does not answer. 12x
> "dpcd_set_link_settings ... failed" plus "enabling link 1 failed: 15". This
> matches what I saw on 7.0.0-48.
> 
> With the change from my previous mail, the issue is resolved.
> 
> Thanks,
> Garrett

