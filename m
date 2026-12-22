Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E59F606A31A
	for <amd-gfx@archiver.kernel.org>; Wed, 23 Dec 2026 08:46:22 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ABEC410F0A8;
	Wed, 23 Dec 2026 08:46:21 +0000 (UTC)
X-Greylist: delayed 8952 seconds by postgrey-1.36 at gabe;
 Tue, 22 Dec 2026 22:51:26 UTC
Received: from 2.mo550.mail-out.ovh.net (2.mo550.mail-out.ovh.net
 [178.32.119.250])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AF77310F0E2
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 22:51:26 +0000 (UTC)
Received: from director2.ghost.mail-out.ovh.net (unknown [10.110.54.71])
 by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4jv6444VfSz5wC4
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 20:22:12 +0000 (UTC)
Received: from ghost-submission-7d56dd4568-rbnwm (unknown [10.110.168.159])
 by director2.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 43466C057B;
 Tue, 22 Dec 2026 20:22:12 +0000 (UTC)
Received: from daluzduque.be ([37.59.142.105])
 by ghost-submission-7d56dd4568-rbnwm with ESMTPSA
 id uY2UBPTbKmsMZw4A9Mu7ow
 (envelope-from <nicolas@daluzduque.be>); Tue, 22 Dec 2026 20:22:12 +0000
Authentication-Results: garm.ovh; auth=pass
 (GARM-105G006c9d028a3-a9fc-40ac-8ef8-06050f65f933,
 1A3A18F57A07771D22A0D8E0B4BF3040D1D4438C) smtp.auth=postmaster@daluzduque.be
X-OVh-ClientIp: 78.129.105.111
Message-ID: <abbb5d75-a29a-4357-879a-0125d6ede176@daluzduque.be>
Date: Tue, 22 Dec 2026 21:22:11 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Nicolas da Luz Duque <nicolas@daluzduque.be>
To: amd-gfx@lists.freedesktop.org
Cc: regressions@lists.linux.dev, stable@vger.kernel.org
Subject: [REGRESSION] drm/amd/display: DCN 4.0.1 panic in
 dml21_program_dc_pipe on 7.3.9
Content-Language: en-US, fr-BE
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
x-ovh-tracer-id: 15849292992772469531
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTEFVYtlDtemquSvE3NUlXyexS03r9e1x1KYDqSTaXZUii/dJ95EhUDB268Z1yXGNcCGceTzPNBLwFW1Uvuwsfg5qaQf1yUzBYIxmhTXJ06qq+kxZ12xEleAWbpj0mRIhc4x4J4/KZ0Hg1YV232D+jDA0X98BO1cTHCQmeOXI0RmZ1UCO4bim6GszhOIZpfc2JiumtaPRVibR0EvngNy3BPTeu0I67BoEhstub955y0xAg8PkHrmKzIPWPLq7YT0+9/POmBf+S6YJKFb6QMkhnSa8UeRZ01PXyh40KcpY3a6+vmQu2BnomzTTK9LdnC6vxLQuyL0EVulb23jbD4+ISZooEhwyPEsRniAcnS3W1HdYv0LU2eH5yHC5LQnOSB28WF8Vd/NqdcI+ul5Qx5tjsD6ego6BJm+qBbx9RuU7RH3oUW3RF+Fm4/WTkCt9TC3zbdK2szsgA35qQg5JYPNTG5HymRJCVGNjj/ScT7VvQFMOhczAe71Ute+mKKWTaGWkyq1V++HLwNtWdo34v4xCe57dqssU62m+0EzAvKXU7z2x2OKgb+/zSVnxBL2eLQoOT2XAWyuqDmxqNZXraVRZUYpRG/m2QVxD4Xm8BFHhNQBpicllvPjaCHNKbW2joAs1x0ieioRrpPcMlQYPbOCHH2CdzUvRV7shBy8eYOWMKQLng
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:46:20 +0000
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
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fedora 45 with kernel 7.3.9-300.fc45.x86_64, my Navi 48 (1002:7550,
DCN 4.0.1) panicked during ordinary GNOME desktop use. No game or
intentional display change. I had used 7.3.8 on this machine without
observing this panic. Other users report the same version boundary.
This is intermittent; I have not bisected it or tested 7.3.10 or mainline.

Existing report and discussion:
https://gitlab.freedesktop.org/drm/amd/-/work_items/6307

The drm_panic QR trace starts mid-oops in commit_work. With matching
Fedora debuginfo and disassembly (amdgpu build ID
69287daef00a433bd955396893b4293af4569c40), the call sites are:

   memcpy+0xc/0x30 (RSI=0, CR2=0, RCX=RDX=0x160)
   dml21_program_dc_pipe+0x1e6/0x300 [amdgpu]
   dml21_calculate_rq_and_dlg_params.isra.0+0x1f2/0x8e0 [amdgpu]
   dml21_mode_check_and_programming+0x206/0x270 [amdgpu]
   dcn401_validate_bandwidth+0xca/0x230 [amdgpu]

The caller is the dc_main_pipes call at dml21_wrapper_fpu.c:114, not
the guarded phantom call at :117. The callee nevertheless takes the
SUBVP_PHANTOM branch at dml21_utils.c:222 with a null source for
phantom_plane.pipe_regs[0]. All 11 amdgpu frames and offsets match
https://gitlab.freedesktop.org/drm/amd/-/work_items/6327

Other reporters saw "Failed to allocate phantom plane" beforehand.
My local journal did not capture that message. The suspected trigger
is the kvmalloc fallback restriction in stable commit f0844aaa1144
(upstream 693c2e04e3f1), not a confirmed culprit. The analysis in
https://gitlab.freedesktop.org/drm/amd/-/work_items/6307#note_3867836
suggests a failed plane allocation may leave a phantom stream behind:
the stream is added first, while subsequent removal requires a plane.

Is anyone already handling the SubVP failure path? I am working on an
isolated regression test for cleanup and subsequent validation, and
would like to coordinate rather than duplicate work.

#regzbot introduced: v7.3.8..v7.3.9
#regzbot link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6307

Analysis and drafting were AI-assisted using the local trace and
matching debug symbols and sources.

Nicolas da Luz Duque
