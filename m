Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD18606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 08:05:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=freenet.de header.i=@freenet.de header.a=rsa-sha256 header.s=mjaymdexmjqk header.b=pZmGyI7f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50A7710FC41;
	Tue, 15 Dec 2026 08:05:47 +0000 (UTC)
X-Greylist: delayed 307 seconds by postgrey-1.36 at gabe;
 Mon, 14 Dec 2026 21:06:12 UTC
Received: from mout.freenet.de (mout.freenet.de [194.97.204.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B06BF10E0FB
 for <amd-gfx@lists.freedesktop.org>; Mon, 14 Dec 2026 21:06:12 +0000 (UTC)
Received: from [2001:748:400:1319::4] (helo=sub4.mail.fnrz.de)
 by mout5.mail.fnrz.de with esmtpa (ID viktor.jaegerskuepper@freenet.de) (port
 25) (Exim 4.98.2 #2) id 1xdDAM-00000002KqL-09NU;
 Mon, 14 Dec 2026 22:01:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=freenet.de; 
 s=mjaymdexmjqk;
 h=Content-Transfer-Encoding:Content-Type:Subject:Cc:To:From:
 MIME-Version:Date:Message-ID:Sender:Reply-To:Content-ID:Content-Description:
 Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
 In-Reply-To:References; bh=bI+k2DgLuqGn8wsBBt7jpVrCLAv0dahwJpkFYYiJZ2M=; b=pZ
 mGyI7f3x99wv3CugGmfslQiqIY+Bq2IXkH+gehzHNflqil8tYr0mIVDqYfXIUCCWFfgxzk24/IyoB
 NhJXwvSs6d8gkrkd2lmtkcjSNrEKBrGrHMhEbrPekGwN7exRvz8BdyIPPWNoSO6lYbcaVwhTTLzQi
 TaxUBZfxUR8Elz0F0H7SzzJvjXeV0QnKRZo/X8Dk0ZT8qc39Q/GK3K+7FKZBiIb6wjM/zcLgHZRRY
 IRHOZ2l/8jtfi7frgi8l3v2WkEtvuMLVSZT2NMcU5NelfYx0kHIY6RpgfiT7/x9n3lC9hd4/+DJCM
 S+PQMz6I+xwhTMO66+4ByepkRZIWSyHA==;
Authentication-Results: freenet.de;
 iprev=fail smtp.remote-ip=2a02:8071:6b15:3140:a9f5:d7bf:8f8b:83e8;
 auth=pass (PLAIN) smtp.auth=viktor.jaegerskuepper@freenet.de
Received: from [2a02:8071:6b15:3140:a9f5:d7bf:8f8b:83e8] (port=40292
 helo=[127.0.0.1])
 by sub4.mail.fnrz.de with esmtpsa (ID viktor.jaegerskuepper@freenet.de)
 (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (port 465) (Exim
 4.98.2 #2) id 1xdDAL-00000009H81-3a6s;
 Mon, 14 Dec 2026 22:01:01 +0100
Message-ID: <1ab91277-e7cd-4493-b533-92bbce76e0a4@freenet.de>
Date: Mon, 14 Dec 2026 22:00:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
From: =?UTF-8?B?VmlrdG9yIErDpGdlcnNrw7xwcGVy?=
 <viktor_jaegerskuepper@freenet.de>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Dan Wheeler <daniel.wheeler@amd.com>,
 Wayne Lin <Wayne.Lin@amd.com>,
 Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>,
 Harry Wentland <harry.wentland@amd.com>, James Lin <pinglei.lin@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org,
 viktor_jaegerskuepper@freenet.de
Subject: Backport request for two AMD display commits
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-FN-MUUID: 179728206144A37DB47402O
X-Scan-TS: Mon, 14 Dec 2026 22:01:01 +0100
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
X-Spam-Status: No, score=-2.3 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Greg and Sasha,

please backport the following two commits from mainline to the 7.3 stable kernel:

7e3c6322940e drm/amd/display: Add RGBA8888 surface pixel format support
3024a6cb596a drm/amd/display: Fix DCE crossbar for RGBA8888 surface format

Both have "Cc: stable@vger.kernel.org". They fix an issue which can lead to
freezes of the KDE GUI under certain conditions and which affects all
generations supported by the amdgpu driver, see [1].

Thanks,
Viktor

[1] https://gitlab.freedesktop.org/drm/amd/-/issues/5339
