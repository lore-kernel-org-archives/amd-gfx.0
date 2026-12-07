Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACC1606A335
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 13:54:03 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2767010E736;
	Tue,  8 Dec 2026 13:54:03 +0000 (UTC)
Received: from mout.perfora.net (mout.perfora.net [74.208.4.197])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70A6B10F4C4
 for <amd-gfx@lists.freedesktop.org>; Mon,  7 Dec 2026 17:16:50 +0000 (UTC)
Received: from client.hidden.invalid by mrelay.perfora.net (mreueus002
 [74.208.114.78]) with ESMTPSA (Nemesis) id 0MWDHz-1xyznd2leT-00K4yo; Mon, 07
 Dec 2026 18:11:44 +0100
Date: Mon, 7 Dec 2026 12:11:39 -0500
From: Jeremy Day <jsday@noreason.ca>
To: Jeremy Day <jsday@noreason.ca>
Cc: amd-gfx@lists.freedesktop.org
Subject: Re: [PATCH] drm/amdgpu: Keep bo referenced until
 amdgpu_userq_bo_validate is done with it
Message-Id: <20261207121139.24e21ce7ac087004b37dbfea@noreason.ca>
In-Reply-To: <20261124092457.95ac1f6267acac49b8c202e9@noreason.ca>
References: <20261124092457.95ac1f6267acac49b8c202e9@noreason.ca>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:NXwUvjxlewuaWNnGVxaDshiorLmV8rkoGbZ1dILunE1W1Y00qrc
 RhrsN42O3HCnMBqzuwlzjalSRwIy27YSdy5/ci61vbGF3Z54/m2U/XJ9Gr84b67MmkvhbkJ
 Ne4gcMputrXQJ3JndSJCGjQ+TeuB/4cdLs1PbTPi5ztJNTFvkKbr1yCkTw0cOHd+bcJ78+S
 PPHQNMeYX+YIvihl28lQA==
UI-OutboundReport: notjunk:1;M01:P0:bxtS2yE3UEw=;VF/N80srmRX6G+X26I9aQndnI2s
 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
X-Mailman-Approved-At: Tue, 08 Dec 2026 13:54:02 +0000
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


It did seem to avoid the problem on my system but it's no longer needed; the root cause must have finally been addressed elsewhere.
