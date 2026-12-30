Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA179606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 10:09:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=integralblue.com header.i=@integralblue.com header.a=rsa-sha256 header.s=s202612 header.b=EnD6NfLY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C8E710EBAC;
	Wed, 30 Dec 2026 10:09:12 +0000 (UTC)
Received: from smtpauth.rollernet.us (smtpauth.rollernet.us [208.79.240.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4106910E062
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 04:14:38 +0000 (UTC)
Received: from smtpauth.rollernet.us (localhost [127.0.0.1])
 by smtpauth.rollernet.us (Postfix) with ESMTP id 5F19E2800C0B;
 Tue, 29 Dec 2026 20:14:31 -0800 (PST)
Received: from irrational.integralblue.com (unknown
 [IPv6:2600:4040:550c:3b00:2393:6a53:c156:a570])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (Client did not present a certificate)
 by smtpauth.rollernet.us (Postfix) with ESMTPSA;
 Tue, 29 Dec 2026 20:14:30 -0800 (PST)
Received: by irrational.integralblue.com (Postfix, from userid 1000)
 id 72E896FFD2A; Tue, 29 Dec 2026 23:14:25 -0500 (EST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=integralblue.com;
 s=s202612; t=1798604065;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Oc8bPZwn14VptPynvsa7ktgT5AvDvlp+IwI7kimHMbY=;
 b=EnD6NfLYalMblnyDWp2xJW0ihmCEQxLFJg9YGulqk4j1yq8X4bOzbNYBnPZArAYP+CLJub
 wusbuvCs2bH8MZJfaz5AmKXbitSVE9g2AqOykChl6hqYKzTvBGn9qPcE3jOL5qIqm/XX7z
 J68NaQ9kWMMg9E2THIQCUw9cJXJpDJzWkFIna71EcnVQWLGpf5ZxHT0ppEwNK5CCqgbjbY
 cUVJzoX+XW7H0JGv8eIMIbolmpP+iTXfM211/aQ+MrNQDrgOR3j6c98TbfMrVuX2rZpzOp
 bOqxhWJMqG1Fs9f5C31UnMQFjRb70OGaIW+eBoSWuMZB2cSU5bZkmc02ApIgTPupm5PgRZ
 6mGXSyt4feYS4l5VFVnycXumiqMeYej+zZk9j1ZJ8JpTLYefvNxE6FGDp4eeTThlYiLena
 q5p62IZ9y8xWrv/JoZtLUBTkYtDl+vYF7ytmtKVQZD00DTkKQlql3AwTMfdJfktF2mQiFw
 u+YotpF5OqFMXTsEIPgFaWXCgjiDLh4INn5izHBlmB/fwXbIv/QgjE2htKGvW0+eYvlYj4
 ekLvWYkotG/Hffklj1GbQE1D8ZoQNLnevc3ff3xYPYIZMq0fFXM/XUpgSHY+DOFXfyZ5a8
 2oEthL++qXpCc9CRUdundtNfv2LFMe8OEoMaqmBM5oSOzS6dpVW5A=
From: Craig Andrews <candrews@integralblue.com>
To: Dusica.Milinkovic@amd.com
Cc: Jesse.Zhang@amd.com, lijo.lazar@amd.com, alexander.deucher@amd.com,
 christian.koenig@amd.com, amd-gfx@lists.freedesktop.org
Subject: Re: [PATCH v7 0/2] drm/amdgpu: force complete HW fences only after
 the engines are stopped
Date: Tue, 29 Dec 2026 23:14:23 -0500
Message-ID: <20261230041423.16117-1-candrews@integralblue.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222142840.18992-1-Dusica.Milinkovic@amd.com>
References: <20261222142840.18992-1-Dusica.Milinkovic@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rollernet-Abuse: mailto:abuse@rollernet.us https://www.rollernet.us/policy
X-Rollernet-Submit: Submit ID 205590.6b348526.78328.0
X-Mailman-Approved-At: Wed, 30 Dec 2026 10:08:50 +0000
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026, Dusica Milinkovic wrote:
> - The bare metal full reset path (force completion after posting the
>   ASIC) is not tested.

I tested this path on an RX 580 (Polaris10, gfx8, BACO reset), with the
series applied to 7.4.0. It fixes a reset deadlock I hit on that card.

The deadlock, without the series: a compute job times out, the IP block
soft reset fails, and the driver falls back to a BACO reset. The hung
ring has sched.ready == false at that point, so
amdgpu_device_pre_asic_reset() skips it and its fences are never force
completed. The IB test after the reset then fails on that ring with
-110, which causes a second reset, and that one blocks forever in
amdgpu_fence_emit(), waiting for the old fence while holding the reset
lock:

  ring comp_1.1.0 timeout, signaled seq=48, emitted seq=49
  BACO reset
  IB test failed on comp_1.1.0 (-110)
  ib ring test failed (-110)
  BACO reset
  INFO: task kworker/u64:12:111 blocked for more than 122 seconds.

I first hit this with a normal compute workload. To reproduce it on
demand I used a local debug patch that makes the soft reset report
-ETIMEDOUT and clears sched.ready on the hung ring, plus a Vulkan
compute shader that runs past the job timeout.

Results with that debug patch:
- without the series: deadlock as above (1 of 1)
- with the series: 3 of 3 recovered, with a single BACO reset each, no
  IB test failures and no hung tasks. Compute jobs submitted after the
  resets completed with correct results.

Both kernels also had a few other local patches: an SPM VMID change, one
that skips the reset when the timed out job has already signaled (not
the case in these tests), and fbdev blanking fixes. Both ran with
amdgpu.debug_mask=0x4 (soft recovery disabled). I did not test the case
from your open question, where the reset itself or posting the ASIC
fails.

Tested-by: Craig Andrews <candrews@integralblue.com> # RX 580, BACO
