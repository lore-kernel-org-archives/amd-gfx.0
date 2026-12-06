Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B2B606A31D
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bVJwrkf3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26F0610E3BC;
	Mon,  7 Dec 2026 04:11:44 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1BFD410EAA8;
 Sun,  6 Dec 2026 23:10:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id B81AE40A45;
 Sun,  6 Dec 2026 23:10:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4311D1F00A07;
 Sun,  6 Dec 2026 23:10:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1796598647;
 bh=Uu8JyE5giv53ryggavKoOEoCeyKSfPg5JVtlU1ByuqM=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=bVJwrkf3yG/b8SAL8CbiGT/8JydLeyDEjxozi8XRbCj4YWK6WRRZ8UdauaVVhuN04
 ZR+mZ7IXy7HOyC1SfJwi3vbgrHaQx9oyUMpv8WRhp/cHLf+F2Xsnc6EW7i1aiTQ3pc
 l8J8DMcpnXI6zb33UnclEwhCt/rJj4KCS2W/IYQU=
Date: Mon, 7 Dec 2026 08:10:42 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ian Rogers <irogers@google.com>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Danilo Krummrich <dakr@kernel.org>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] drm/amdgpu: Wait for xcp sysfs kobject release on fini
Message-ID: <2026120735-outskirts-caloric-4743@gregkh>
References: <20261206172242.3911853-1-irogers@google.com>
 <20261206172242.3911853-2-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206172242.3911853-2-irogers@google.com>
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

On Sun, Dec 06, 2026 at 09:22:41AM -0800, Ian Rogers wrote:
> struct amdgpu_xcp_res_details (embedded in struct amdgpu_xcp_cfg) and
> struct amdgpu_xcp (embedded in adev->xcp_mgr) each embed a struct
> kobject whose kobj_types lacked .release callbacks. On teardown or
> kobject_init_and_add() error unwind, the enclosing structures can be
> freed before final kobject cleanup completes (for example under
> CONFIG_DEBUG_KOBJECT_RELEASE=y).
> 
> In addition, amdgpu_xcp_sysfs_entries_init() adds xcp->kobj for every
> slot with xcp->ddev set (regardless of xcp->valid, which dynamically
> controls attribute visibility via amdgpu_xcp_attrs_is_visible()), while
> amdgpu_xcp_sysfs_entries_fini() previously skipped !xcp->valid slots and
> amdgpu_xcp_sysfs_entries_init()'s error path did not unwind earlier
> slots.
> 
> Add completion-based release callbacks to xcp_cfg_res_sysfs_ktype and
> xcp_sysfs_ktype, remove/put/wait on teardown and error unwind, and key
> amdgpu_xcp_sysfs_entries_fini() / amdgpu_xcp_sysfs_entries_update() off
> xcp->kobj.state_in_sysfs.

Ick, can you rewrite all of this in your own words?  It's a lot of
function names that are pointless in a changelog, right?

Just describe why you are doing this.  And of course, please test as
again, using a completion for a kobject is usually not a good idea...

thanks,

greg k-h
