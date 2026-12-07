Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB3DF606A322
	for <amd-gfx@archiver.kernel.org>; Mon,  7 Dec 2026 04:12:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d5KDExfI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 583A110EE5B;
	Mon,  7 Dec 2026 04:12:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4B25F10E481;
 Mon,  7 Dec 2026 00:49:12 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2293860AB4;
 Mon,  7 Dec 2026 00:49:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BA7D1F0093B;
 Mon,  7 Dec 2026 00:49:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
 s=korg; t=1796604551;
 bh=6Y8cy9c8XH2vNLGMpgkJ6nyzxoOiKwy471N1wjuq+r4=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=d5KDExfIjNP9lr+QyLXUUWdBEh7JwKhzikDCfTwbG+k59wyCnqICgnlTZXGd6At3w
 wn5ZNstfHudwddLHKLSWM+g1qdpdRsgtiA2X0br41WYhOBD70HdOcqsNo9jt4i8pf+
 UjLVGDCFDG+8cter8KSf/YpZGzJ/xMqyitx1I220=
Date: Mon, 7 Dec 2026 09:49:09 +0900
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Ian Rogers <irogers@google.com>
Cc: Alex Deucher <alexander.deucher@amd.com>,
 Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Danilo Krummrich <dakr@kernel.org>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] drm/amdgpu: Wait for xcp sysfs kobject release on fini
Message-ID: <2026120730-canning-coyness-896c@gregkh>
References: <20261206172242.3911853-1-irogers@google.com>
 <20261206172242.3911853-2-irogers@google.com>
 <2026120735-outskirts-caloric-4743@gregkh>
 <20261207003418.550350-1-irogers@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207003418.550350-1-irogers@google.com>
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

On Sun, Dec 06, 2026 at 04:34:18PM -0800, Ian Rogers wrote:
> Hi Greg,

There is no context here at all, what email client are you using that
strips everything off?  Surely you aren't using a LLM to send email,
right?

Remember, some of us get 1000+ emails a day, proper context is REQUIRED.

greg k-h
