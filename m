Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4107606A31F
	for <amd-gfx@archiver.kernel.org>; Sat,  2 Jan 2027 10:51:50 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D137D10EC8B;
	Sat,  2 Jan 2027 10:51:43 +0000 (UTC)
Received: from mout.perfora.net (mout.perfora.net [74.208.4.194])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8B2910E2D3
 for <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 18:02:19 +0000 (UTC)
Received: from client.hidden.invalid by mrelay.perfora.net (mreueus004
 [74.208.114.78]) with ESMTPSA (Nemesis) id 1MSLIq-1xuQIk3PCq-00QytS for
 <amd-gfx@lists.freedesktop.org>; Thu, 31 Dec 2026 19:02:18 +0100
Date: Thu, 31 Dec 2026 13:02:13 -0500
From: Jeremy Day <jsday@noreason.ca>
To: amd-gfx@lists.freedesktop.org
Subject: Re: [PATCH] drm/amdgpu: Keep bo referenced until
 amdgpu_userq_bo_validate is done with it
Message-Id: <20261231130213.63b350221d8f6988f1dbf820@noreason.ca>
In-Reply-To: <20261207121139.24e21ce7ac087004b37dbfea@noreason.ca>
References: <20261124092457.95ac1f6267acac49b8c202e9@noreason.ca>
 <20261207121139.24e21ce7ac087004b37dbfea@noreason.ca>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:6ZgMPK3l+bcLV7a8gfhtNU1UwMoV2EDWCqjkhcmbIIz+u00rpXs
 kNJFyIDRzY8OSyaP3b22S+XJv2JeFrhg2orT/DyDJOMww/2/wgRNamHfNPCAycorLjiS7FL
 V+YOsN9oq63zjpiMQ2vEHdOKxRvwD9TYo9XL8AYnd1QfI6jc8k8bdRN1y1Y7XHpeJeqCpxb
 ewP8u/c6F23H6E6xDWovQ==
UI-OutboundReport: notjunk:1;M01:P0:+Rbktdh+QDU=;XkiJfCpnwXBu7bEtIbVAJDaDufk
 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
 RvlwbUMNeRRtxeB88uGZVVoGToQQ==
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:51:36 +0000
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
X-Spam-Status: No, score=-4.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


It seems that the problem was not actually solved elsewhere.  

Kernel version 7.4.0 ran without problem for 10 days but then failed in the usual way.  Since the problem has recurred with greatly differing frequency in previous builds since 7.2 it is not too surprising that it's back to happening less often.

Since that patch successfully prevented errors of this kind when they were much more frequent, and since it has no practical disadvantage that I can discern, I've re-applied it to my build of Linux 7.4.

This morning's page fault, similar to all the others:

[   94.746687] gmc_v10_0_process_interrupt: 127 callbacks suppressed
[   94.746693] amdgpu 0000:0a:00.0: [gfxhub] page fault (src_id:0 ring:24 vmid:6 pasid:20)
[   94.746700] amdgpu 0000:0a:00.0:  Process kitty pid 3742 thread kitty:cs0 pid 3766
[   94.746703] amdgpu 0000:0a:00.0:   in page starting at address 0x0000800181880000 from client 0x1b (UTCL2)
[   94.746705] amdgpu 0000:0a:00.0: GCVM_L2_PROTECTION_FAULT_STATUS:0x00601030
[   94.746706] amdgpu 0000:0a:00.0:      Faulty UTCL2 client ID: TCP (0x8)
[   94.746708] amdgpu 0000:0a:00.0:      MORE_FAULTS: 0x0
[   94.746709] amdgpu 0000:0a:00.0:      WALKER_ERROR: 0x0
[   94.746710] amdgpu 0000:0a:00.0:      PERMISSION_FAULTS: 0x3
[   94.746711] amdgpu 0000:0a:00.0:      MAPPING_ERROR: 0x0
[   94.746712] amdgpu 0000:0a:00.0:      RW: 0x0
