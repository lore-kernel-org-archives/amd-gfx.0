Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22604606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M1CwZHpL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95A6310FC37;
	Tue, 15 Dec 2026 08:05:42 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C96F110E08A
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 08:00:34 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 662D744435;
 Tue, 15 Dec 2026 08:00:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEF811F00936;
 Tue, 15 Dec 2026 08:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1797321634;
 bh=hw8oA/zfDRFEm5PRiLU6NcpdTqnp2pinBNs5/JmqLOQ=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=M1CwZHpLmZSa9KE9GoLtEdH+Xebwd55RK8yPGE9SksB95DQEHMo8BUOwOOT3HeB8E
 RWm/O6A+1zSuNt4mCG5Rg3hSxQmj5FWVimBqGQSkGnG3Jn9UOWtK1IypTYch2B+6Sl
 /h7I7QFKOrL+mAV26vpGEbHs6RndkcqbvberyL2s=
Date: Tue, 15 Dec 2026 08:54:00 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Viktor =?iso-8859-1?Q?J=E4gersk=FCpper?= <viktor_jaegerskuepper@freenet.de>
Cc: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org,
 Dan Wheeler <daniel.wheeler@amd.com>, Wayne Lin <Wayne.Lin@amd.com>,
 Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>,
 Harry Wentland <harry.wentland@amd.com>, James Lin <pinglei.lin@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org
Subject: Re: Backport request for two AMD display commits
Message-ID: <2026121550-handled-denim-805c@gregkh>
References: <1ab91277-e7cd-4493-b533-92bbce76e0a4@freenet.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1ab91277-e7cd-4493-b533-92bbce76e0a4@freenet.de>
X-Mailman-Approved-At: Tue, 15 Dec 2026 08:05:18 +0000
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:00:55PM +0100, Viktor Jägersküpper wrote:
> Hi Greg and Sasha,
> 
> please backport the following two commits from mainline to the 7.3 stable kernel:
> 
> 7e3c6322940e drm/amd/display: Add RGBA8888 surface pixel format support
> 3024a6cb596a drm/amd/display: Fix DCE crossbar for RGBA8888 surface format
> 
> Both have "Cc: stable@vger.kernel.org". They fix an issue which can lead to
> freezes of the KDE GUI under certain conditions and which affects all
> generations supported by the amdgpu driver, see [1].

They are in my queue to get to "soon", thanks.

greg k-h
