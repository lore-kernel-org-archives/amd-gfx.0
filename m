Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AAC9606A31F
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=FuQ52u2M
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F9E110E975;
	Mon,  7 Dec 2026 04:11:49 +0000 (UTC)
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de
 [188.68.63.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7945B10E1E6
 for <amd-gfx@lists.freedesktop.org>; Sun,  6 Dec 2026 10:55:43 +0000 (UTC)
Received: from mors-relay8203.netcup.net (localhost [127.0.0.1])
 by mors-relay8203.netcup.net (Postfix) with ESMTPS id 4jj2Fn4LkMz8qs0;
 Sun,  6 Dec 2026 10:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
 s=key2; t=1796554541;
 bh=ilucCQSgDSV4H3mTOJnVzguTKnuScxCQfZENrFIdfAs=;
 h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
 b=FuQ52u2MXLjxyTKcGmDA0+L2sDLDIp4kDe2CmAjm9B56SSybjjMwbgQOu/UqH19cq
 2a60GbeORYwjIEIP8CKyoHviEehNeQoHWuKaw7QFYb9mjgqNfDXHx5MQRMXmoterby
 KiAcm9MZvz5B/2vfXZJkQO/lhGFozAh9J7YWbwUlim6tygObFdc2DMDk8VOk+y7DAo
 ES684N76F0yb4SUkJqoWnTXu0O7h+GV84dtlAVR73iat9JEFJMz557GW8Tse8Sqs2R
 H3PRDiu8yx7aThG6UH0Q+9+dB3FuXEvd4L+W9WPHlm1/am1ZIRn3YC3ehcgnidTPDt
 PNDo2GazxdopA==
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
 by mors-relay8203.netcup.net (Postfix) with ESMTPS id 4jj2Fn3fjlz8qmS;
 Sun,  6 Dec 2026 10:55:41 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at policy01-mors.netcup.net
X-Spam-Score: -2.899
X-Spam-Level: 
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (P-256) server-signature RSA-PSS (2048 bits) server-digest
 SHA256) (No client certificate requested)
 by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jj2Fl26YHz8v1w;
 Sun,  6 Dec 2026 11:55:39 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown
 [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
 by mxe9fb.netcup.net (Postfix) with ESMTPSA id 5FE155F8B3;
 Sun,  6 Dec 2026 11:55:34 +0100 (CET)
Authentication-Results: mxe9fb;
 spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f)
 smtp.mailfrom=regressions@leemhuis.info
 smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <589ace3e-5c10-400c-8273-159bf92d8b56@leemhuis.info>
Date: Sun, 6 Dec 2026 11:55:32 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [REGRESSION] Suspected amdgpu graphics regression on Ryzen 9
 7950X since 6.18.58
To: Jeroen Beerstra <jeroen@beerstra.org>, amd-gfx@lists.freedesktop.org
Cc: stable@vger.kernel.org, regressions@lists.linux.dev
References: <729A37E1-250D-469B-B89D-E24DFA4CABE6@beerstra.org>
 <33652FC5-C83F-44F1-9339-E8DFCC417953@beerstra.org>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <33652FC5-C83F-44F1-9339-E8DFCC417953@beerstra.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179655453465.1628396.4255455077903958718@mxe9fb.netcup.net>
X-Rspamd-Server: rspamd-worker-8404
X-Rspamd-Queue-Id: 5FE155F8B3
X-NC-CID: Wsq1vagsDzHgPhAcAMqKVRnFMlW/ZZLREKEFL3gzd8CJ7ctaykc=
X-Mailman-Approved-At: Mon, 07 Dec 2026 04:11:42 +0000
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
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/5/26 23:30, Jeroen Beerstra wrote:
> It turned out 6.18.57 is also good.
> 
> I did a git bisect, good was defined as:
>     • 
> Able to boot into run level 5 with gem
>     • Able to start a GNOME 40 session
>     • Able to reboot the system cleanly form GNOME
>     • Able to start and run a Windows 11 kvm/qemu guest with the NVIDIA card in passthrough mode via vfio
>     • Able to cleanly power off the Windows 11 cvm/qemu guest from within Windows
>     • Able to start the Windows 11 guest again after that
> Bad as anything else.
> 
> According to git bisect the first offending commit is:

hmmm, a xfs commits is a bit odd, but definitely possible. Just to be
sure: could you first verify if latest 6.18.y is still affected and if
reverting that commits there fixes the problem (you might need to revert
later xfs changes that touch the area to do that, if there are any).

Ciao, Thorsten

> commit 4b963fddf470fc55838349bdca5e86e816e68df0 (HEAD)
> Author: Long Li <leo.lilong@huawei.com>
> Date:   Tue Mar 17 09:51:54 2026 +0800
> 
>     xfs: factor out xfs_attr3_leaf_init
>         [ Upstream commit e65bb55d7f8c2041c8fdb73cd29b0b4cad4ed847 ]
>         Factor out wrapper xfs_attr3_leaf_init function, which exported for
>     external use.
>         Reviewed-by: Darrick J. Wong <djwong@kernel.org>
>     Signed-off-by: Long Li <leo.lilong@huawei.com>
>     Signed-off-by: Carlos Maiolino <cem@kernel.org>
>     Stable-dep-of: b854e1c4eff3 ("xfs: close crash window in attr dabtree inactivation")
>     Signed-off-by: Sasha Levin <sashal@kernel.org>
> 
>  fs/xfs/libxfs/xfs_attr_leaf.c | 22 ++++++++++++++++++++++
>  fs/xfs/libxfs/xfs_attr_leaf.h |  3 +++
>  2 files changed, 25 insertions(+)
> 
> Logs are attached. Furthermore I verified that this particular problem does not seem to exist on 7.4-rc5 which was current at the time I ran these tests.
> 
> If more information is required I am willing to provide that. I realize this problem is probably very specific and not very common but it has been bugging me for some time now and these days it is just a matter of time before some critical CVE appears that would leave me vurnable and unable to update now.
> 
> 
> 
> 
> Regards,
> 
> Jeroen Beerstra
> 
>> Op 17 nov 2026, om 13:46 heeft Jeroen Beerstra <jeroen@beerstra.org> het volgende geschreven:
>>
>> I am experiencing graphics problems on AlmaLinux 9 using the
>> integrated graphics of an AMD Ryzen 9 7950X.
>>
>> Last known good: Linux 6.18.56
>> First known bad: Linux 6.18.58
>> Still affected: Linux 6.18.63
>>
>> The symptoms vary between affected versions:
>>
>> I first noticed a hard lockup when I powered off my Windows 11 kvm session where graphics are rendered to a dedicated Nvidia RTX 5080.
>> So the first suspect was either the Nvidia hardware or kvm/qemu. Later the problem got worse and I was unable to boot into run level 5 where my onboard AMD graphics for my Ryzen 9 7950X gets activated. At some point it appeared my system even needed a cold boot to get in a usable state as there were hardware errors unrelated to the graphics at booted that prevented the boot to continue that disappeared after a complete power off. I think this was with 6.18.59 and 6.18.60 but not completely sure. Currently with 6.18.63 the problem is: hard lockup when I power off my Windows 11 kvm/qemu session with the RTX 5080 in passthrough mode and hard lockup when I end my Gnome session in Linux that uses the onboard AMD graphics, so my primary suspect is the amd driver. Because of the hard lockups nothing gets logged, but I’m sure there are ways around that.
>>
>> Steps to reproduce:
>>
>>    • Boot into run level 5 on AMD graphics
>>    • Reboot
>>    • Lockup
>>
>> I currently use 6.18.56, which does not exhibit the problem.
>>
>> These kernels are built using rpmbuild from unmodified upstream
>> sources, without additional source patches. The RPM spec is based
>> on ELRepo's spec, with local changes for Secure Boot signing.
>> Secure Boot is enabled.
>>
>> I haven’t changed the kernel config or firmware in between.
>> My setup is:
>>    • AlmaLinux 9
>>    • A custom build 6.18 kernel with secure boot but without patches or other modifications
>>    • I have kernel modules via dkms for: zfs, nvidia and anbox. However the nvidia modules are currently completely disabled at boot.
>>    • System has 128GB RAM, a Ryzen 9 7950X and Nvidia RTX 5080. On the Linux side I run the standard Gnome that comes with AlmaLinux 9: 40 on the onboard graphics for the 7950X and at the same time Windows 11 via kvm/qemu on the RTX 5080.
>>
>> Willing to provide further details if required or perform further debugging.
>>
>>
>> #regzbot introduced: v6.18.56..v6.18.58
>>
>> PS second attempt, didn’t ment to send a HTML message :( 
>>
>> Kind regards,
>> Jeroen Beerstra
> 

