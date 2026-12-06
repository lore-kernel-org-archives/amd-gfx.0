Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEE2B606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N3gWcbo+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 41BB410EEC3;
	Mon,  7 Dec 2026 04:12:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4FF8610E438;
 Sun,  6 Dec 2026 23:06:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 217D543C84;
 Sun,  6 Dec 2026 23:06:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADB6A1F0093B;
 Sun,  6 Dec 2026 23:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1796598415;
 bh=2PWgyGBxa/d+lP467ZRpBg6LGyl0xn5Gg50q7BaSvf0=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=N3gWcbo+IW28UsFqad4K6KLU/iWJaausE66cF1F8Nh2+pKuOA/RHWJANwszY31ANO
 AnBhUSPiD2PdrgMiiqJdHlNStawTk1Uu19PvtmVoFU3QxAkOACRwy0e64FZVBTRNqg
 7eD3S1diRySXdDpzkskWwcevoporFvAV2b/lxcR8=
Date: Mon, 7 Dec 2026 08:06:49 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ian Rogers <irogers@google.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev
Subject: Re: [PATCH 0/2] drm/amdgpu: Wait for xcp and ualink sysfs kobject
 release on teardown
Message-ID: <2026120715-voting-smartness-8292@gregkh>
References: <20261206172242.3911853-1-irogers@google.com>
 <DNDTTLCZAWW6.23A3AE4VWDVI7@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNDTTLCZAWW6.23A3AE4VWDVI7@kernel.org>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 06:30:04PM +0100, Danilo Krummrich wrote:
> (Cc: driver-core)
> 
> On Sun Dec 6, 2026 at 6:22 PM CET, Ian Rogers wrote:
> > Routing note: Based on driver-core-next (commit 45eeed1f8094). Please
> > let us know whether you prefer to Ack these for driver-core-next ahead
> > of v7.5-rc1 or take them via drm-next after v7.5-rc1.
> 
> (Since there is a series of patches of this kind, picking a random one.)
> 
> Except for the checkpatch.pl patch I think this should just wait for v7.5-rc1,
> taking all of those through driver core may create unnecessary conflicts.

Agreed, these are all very very old issues, there's no "rush" on them,
just submit them as normal to the respective subsystems/maintainers for
inclusion that way.

thanks,

greg k-h
