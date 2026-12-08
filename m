Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F77606A31D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 15:09:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Eca581a/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F93810E78A;
	Tue,  8 Dec 2026 15:09:33 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 396F710E78A
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 15:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=08yJg44Qupf9oBwd1cqrROe4xqVFgmTemg9hwwSa3pI=; t=1796742567; x=2112102567; 
 b=Eca581a/k6grQm5liks3YpSymq7XOFPeDRHzTgqwzpTgIWfmlr3iW85jwJRWD++mOpa1L0dleOr
 UzlfXSsfcvMxpKvrXNdB8tZ5peaJMCe6bGEgCRceZtfBlUJhEY639L/FbyGf68XmexZ1cESmwY5Jh
 ElyUQPT49v3iyeB2qp3y+UUKP4AMLmNV+4dJAIbkOSGR+9EsOOei5mf7y0Cp2epJPgxIBQtV8A8Dt
 JlP/gB3R8VGP4zuv939jwk5m+TVTeV3jThkrqSpkTrLTpH/AuiMCAX2Ify1mfYQArI2A6VDCsz+C8
 r6AAJu5LHsKYZwci/2Df/rzggyemW9gaMS+A==;
Received: from [81.79.79.1] (helo=localhost)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <tvrtko.ursulin@igalia.com>)
 id 1xawon-00000003WgQ-2MIg; Tue, 08 Dec 2026 16:09:25 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org
Cc: kernel-dev@igalia.com, David Francis <David.Francis@amd.com>,
 Harish Kasiviswanathan <Harish.Kasiviswanathan@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Subject: [PATCH v5 0/7] Tiny steps towards amdgpu checkpoint and restore
Date: Tue,  8 Dec 2026 15:09:13 +0000
Message-ID: <20261208150920.40443-1-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,HK_RANDOM_FROM,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Cover letter is written mostly for people who already know what checkpoint and
restore is, so I will just restate the high level goal - To be able to
checkpoint and restore purely a rendernode process (so no kfd in the picture).

And for people not too familiar what it is, probably best to first read about it
here: https://criu.org/Main_Page.

There are three pieces of work here:

1.
This kernel series which adds new uapi to amdgpu.

2.
A new IGT test cases for newly added UAPI, including a manual test case used
with the actual checkpoint and restore process, which helped me find what
doesn't work and to verify what I added.

https://cgit.freedesktop.org/~tursulin/intel-gpu-tools/log/?h=amd-criu

The IGT starts out adding some very basic tests (first commit) which are laid
out in order of increasing complexity.

Following commits then add more tests and by the end, with all these series
combined, they all pass apart from the forking subtest. But that one I am
leaving out of scope for now.

(And to be clear, before this work, none of the tests cases can pass.)

3.
Changes to the amdgpu CRIU plugin which use the above uapi, among other changes.

https://github.com/tursulin/criu/pull/new/amdgpu-render-node-rfc

As a picture is worth a thousand words the best I can do is some from terminal
pastes showing it all in action.

Terminal 1:

$ sudo ~/build-holo/tests/amdgpu/amd_criu --r busy-client-content
IGT-Version: 2.3-ge37a85b91 (x86_64) (Linux: 7.1.0-rc2-cfs x86_64)
Using IGT_SRANDOM=1779805687 for randomisation
Opened device: /dev/dri/renderD128
Starting subtest: busy-client-content
Start checkpointing within 10 seconds...

Now switch to terminal 2:

$ sudo /usr/local/sbin/criu dump -t `pgrep amd_criu | head -1` \
  -L /usr/local/lib/criu/ -vvv -o criu.log -j --link-remap --tcp-established \
  --file-locks --ext-unix-sk

Back to terminal 1:

...
Killed # This is normal - CRIU dump has saved and terminated the process

Back to terminal 2, lets restore it:

$ sudo /usr/local/sbin/criu restore  -L /usr/local/lib/criu/ -vvv \
  -o restore.log --shell-job --link-remap --tcp-established --file-locks 
  --ext-unix-sk
Subtest busy-client-content: SUCCESS (10.739s)

And that is it. Client which was busy looping submitting a SDMA_NOP IB was
successfuly checkpointed and restored to completion. It both ran for the
remainder of the indented duration and we checked buffer content was as
expected at the end.

There is definitely more to do. Play more with exported buffers, syncobjs,
fences, buffer objects lists, but for now this looks like a small step in the
right direction.

v2:
 * Dropped the reserved VM ID query.
 * Made userptr address an explicit union in the bo list entry uapi.
 * Changed copy buffer from synchronous to providing a fence to userspace.
 * Rebased for removal of ctx->guilty.

v3:
 * Reworked for XArray context handling which landed in the meantime.
 * Implemented feedback from Christian:
   * Copy buffer:
     * Use syncobj timeline instead of sync_file.
     * Add offset and size support.
     * Use DMA_RESV_USAGE_BOOKKEEP.
   * Rework userptr detection and fetching of flags (new patches in series).

v4:
 * Catchup with upstream amdgpu changes.

v5:
 * Review feedback as per individual patch change logs.

Tvrtko Ursulin (7):
  drm/amdgpu: Check correct field in amdgpu_ttm_tt_is_userptr()
  drm/amdgpu: Move amdgpu_ttm_tt_is_userptr() under conditional
    compilation
  drm/amdgpu: Extend amdgpu_ttm_tt_get_userptr() to return flags
  drm/amdgpu: Extend listing of buffer handles with the userptr object
    flag
  drm/amdgpu: Add a new ioctl for listing client contexts
  drm/amdgpu: Add context handle renaming operation
  drm/amdgpu: Add driver managed buffer copy

 drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c  | 144 ++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c  |   4 +-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.c  | 146 ++++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_gem.h  |   4 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c  |  46 +++----
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.h  |  16 ++-
 drivers/gpu/drm/amd/amdkfd/kfd_chardev.c |   4 +-
 include/uapi/drm/amdgpu_drm.h            |  67 ++++++++++-
 8 files changed, 393 insertions(+), 38 deletions(-)

-- 
2.56.0

