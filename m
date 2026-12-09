Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28BBB606A31D
	for <amd-gfx@archiver.kernel.org>; Wed,  9 Dec 2026 15:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVvcEo50
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF2DA10E845;
	Wed,  9 Dec 2026 15:01:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 12B1B11233C
 for <amd-gfx@lists.freedesktop.org>; Wed,  9 Dec 2026 15:01:49 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D99AB41674;
 Wed,  9 Dec 2026 15:01:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E4DE1F0092B;
 Wed,  9 Dec 2026 15:01:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796828508;
 bh=RqKs/dX0G4NTTI0zghxrorrKWjXo4TH/OCCSA+Mq9Wo=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=eVvcEo506hP76oTBgo6MyU60YcTPZXSohF34Qf2YeqZwRZfZcScJwDa73b2r2SkpW
 tuztg3xRBotud3tnMC9eCt2bAVZ+dQ51USMSUYJr71lgFLKtH9kWoHeIeL8WOuM3oA
 SeaP/t+6dOsu7ZRSanztyEdbd4bCFxDpC4ie/1TLKihfCIVO6ybwwxJXZ0B6HkKGIK
 UFc0cVC2t6FbQx+E35PmBy2mL7gW3YNPa0XfsDQHRKAZSdtYZTXDFVTlpB1FC1Qh5B
 cCvnAICJHm3VT1hHzXPJn5yWfFmZ2uYiXfpgajOhuChqe3H5TEnHjUhyN+nL0QrfZp
 KrGfEz+e4RdPQ==
Date: Thu, 10 Dec 2026 00:01:46 +0900
From: Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: "Lazar, Lijo" <lijo.lazar@amd.com>, amd-gfx@lists.freedesktop.org
Subject: Re: [PATCH] drm/amdgpu: add an apu sysfs file
Message-ID: <20261209145111.GA1974478@rocinante>
References: <20261208-amd-staging-drm-next-v1-1-c69f7abdb413@amd.com>
 <09ec55d7-4cde-4e8c-a01d-09dbd3b77e58@amd.com>
 <12ef1706-b43f-4c93-b7d2-9e3978c18e18@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <12ef1706-b43f-4c93-b7d2-9e3978c18e18@amd.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

> > > Scripting software currently has no direct way to tell whether an amdgpu
> > > device is an APU or a dGPU, and has to infer it from heuristics such as
> > > the presence of other sysfs files or PCI IDs.  Lower level software
> > > could use an IOCTL.
> > > 
> > > Add a read-only apu file that reports 1 for an APU and 0 for a discrete
> > > GPU, and document it in the amdgpu driver-misc documentation.
> > 
> > An indirect way is - for a discrete board, we keep a board_info
> > attribute. That will be missing for APU
> > 
> > https://github.com/torvalds/linux/blob/master/drivers/gpu/drm/amd/
> > amdgpu/amdgpu_device.c#L386
> > 
> 
> Yeah; there's a variety of indirect ways.  Another is to look for 'rom' file
> missing or not.

To add a bit of colour here...

The idea here was to have something simple, easy to use and always present,
such that we wouldn't have to handle odd adjacent attributes, any sort of
path presence or absence checks, error codes (e.g., do I get -EINVAL or
-ENOTSUPP when I access this attribute?; both are pain to deal with from
shell scripts), etc., or as an alternative having to write more/dedicated
code to query ioctls (which would require some environments to at least
have large Python or Perl distribution installed just to query a single
data point, albeit not really a kernel problem, I know).

Hence, the "apu" on AMD platforms, and perhaps "dgfx" on Intel for i915 and
xe, just to keep things aligned with vendor-preferred nomenclature.

> I think if we don't do this patch we should at least document the way that
> everyone should use.

If not other way, yes. :)

Thank you,

	Krzysztof
