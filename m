Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C37A7606A31F
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 22:26:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaC2dfKA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D44910E021;
	Fri, 25 Dec 2026 22:26:14 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3248110E021
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 22:26:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1CC38434BB;
 Fri, 25 Dec 2026 22:26:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37D381F000DA;
 Fri, 25 Dec 2026 22:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798237568;
 bh=Swv1aTgIbO2yG3dRNqEoBZmlODgpb1nuM5e6w/cOpMM=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=jaC2dfKAKOB/QmckuS/lFiaBfWR5agcss/gbf8GzXfd6hbdHmDk3H/bCT1l1RyA59
 QC5td6R8/It0IMCU6jGuj6Oj0PMSUBlNJM4Wgvw64iIAlZCtYM6HZ7jEf6mBP9Asp4
 uY2qrd2Os1wVnBRQebH2gIxDwJehoL03cVBPVUoSsMRNsP4hzMJT/14StUmoyFeYGb
 izMUuVOiLJlY3Zs1HlSbvJT2q9BG26CS7B1g+MxMNFiJT/z8a6p502PS24cCfBgLK+
 RUTR4G0cS5k04cSfFxxQgfa2svtIwjJ73MakoJG9DtxXeyFnBSNMkEEtL3lvypdO1b
 R+NPfH+5MEkDg==
From: Sasha Levin <sashal@kernel.org>
To: Gunnar Peiter Batschauer <gunnarpb@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>, Fangzhi Zuo <jerry.zuo@amd.com>,
 Roman Li <roman.li@amd.com>, Alex Deucher <alexander.deucher@amd.com>,
 amd-gfx@lists.freedesktop.org
Subject: Re: Please apply d19964f7f912 ("drm/amd/display: reject invalid
 per-mode FreeSync timing") to 7.4.y and 7.3.y
Date: Fri, 25 Dec 2026 17:25:54 -0500
Message-ID: <2026-12-25-1-daily-reply-r2-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261225134418.7632-1-gunnarpb@gmail.com>
References: <20261225134418.7632-1-gunnarpb@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 25, 2026 at 10:44:18AM -0300, Gunnar Peiter Batschauer wrote:
> Please consider this mainline commit for 7.4.y and 7.3.y:
>
>   d19964f7f9128c3df499c8ce603991ee23163468
>   ("drm/amd/display: reject invalid per-mode FreeSync timing")

Queued for 7.4 and 7.3, thanks. I took its follow-up fix "drm/amd/display:
align VRR timing gate with FreeSync module" along with it: without that
one the new check turns VRR off in every mode below the sink's maximum
refresh.

-- 
Thanks,
Sasha
