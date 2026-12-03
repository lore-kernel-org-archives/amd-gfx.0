Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD1D606A322
	for <amd-gfx@archiver.kernel.org>; Thu,  3 Dec 2026 14:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TU/c0QYu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7134D1128F5;
	Thu,  3 Dec 2026 14:04:02 +0000 (UTC)
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com
 [209.85.215.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C8BC110E4B8
 for <amd-gfx@lists.freedesktop.org>; Thu,  3 Dec 2026 08:52:43 +0000 (UTC)
Received: by mail-pg1-f173.google.com with SMTP id
 41be03b00d2f7-cdece95eca4so3026039a12.1
 for <amd-gfx@lists.freedesktop.org>; Thu, 03 Dec 2026 00:52:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796287963; x=1796892763; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K1bGn/ecGbJYnfDqTp+vIJ6vFiyDqD/1yxExet1Kre4=;
 b=TU/c0QYusuNxzGf/Cw0C/28AI2ojSOfxsME0XqMxWbw7j+h6cJDF+oJMWxQO8LS9UZ
 Tuzf6qY0QdqftaoS9oRP/umxBxJu9XhYasJyTSA3PV6tuJRkDDpknGhvD9JYkhJ83P7B
 kBLMR6lQD0f7AskJXsYx7BQ+uXkmV8EARNIBNC+0rrPGuwMHpB9MkxvW/LNlBz/u/vN+
 7aax7mm/hk8EXDU6zfPsiJeUAcJTta+uYtRyXDrJhWJlFXWL/Tv5ka7dmexfcSjczsFw
 evjeILrh5Czx24IdHDIvSWAPz2DYfQwguplXJlfZrIWCyDaPg4VFdRQ1GTtEuUGDGGEx
 fCWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796287963; x=1796892763;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=K1bGn/ecGbJYnfDqTp+vIJ6vFiyDqD/1yxExet1Kre4=;
 b=ymSe2EkZXPbVJ2NQ0uYndfvV5kalTnUHW49vkwfWcjPpktzeThVz7iDuy5iygaua+Y
 031W6QNJYGef1uIN+v91eWJw25JiAYPCQXS9Z1Lyek2mh3qy8jPQy6OdTXLDJyWIjN8m
 48fSWfLoRyuZTrhJxUy2Lo9C13uUV/BNsd1G0Z8nWxy2Nj325JWsEFdOmvFQ2reOkOOf
 HrGvwfijyK043xyEo4yxT8DRFDS8ywAFGeJMGyhz0xP/H0wpLwDgEgsM+Hq3ANkDdLqL
 9HFjvHugxGWCbVeBIYEuwLLkm+JP91dWx1vUTl9an7tCWcqdBFuYeW3DhkIUEvx90PX/
 bTbg==
X-Forwarded-Encrypted: i=1;
 AL+hErGYux//fCYrkmvcSk18BM+clCW/tYJxIfOh5Or6Ni8tBXN9z2nhFmGELwvztHGxAEft5/9PJ5cG@lists.freedesktop.org
X-Gm-Message-State: APuU4Z97pwVVDmNZYdModbF8+MfLN8k1BaleZt8AKFY2GuSHlstu7385
 a9V46UQILKYlTLRfqBKhHXSq2dNw0SX+W3Lr70EbWa1zpfwWPNGtmcn/
X-Gm-Gg: AZFdTZfZunjHqMi0ZZ7btn+KSi0Nwg9F4ZgEtszkkFynVx72njNrj+PZKYyqu8g7Sn7
 GvGdoveUsMe2zLZN0D8LqUyLuKUopF+KMyPzgfHhiaNft20SXqAN+47waGAWvh2v8skdiyTGKYR
 4eKsXbFc7cspatOXvp9omat3lIpAQwtJl1cVICgkP54BepqopfHq2DZMJRJNBvrTeVB3WmO7nhS
 SJNd4H6oSRWEA5zMhOg9eW39t6b3L5OMhcS56grYjKkiL7qFroGNbdDfQ87dw0Uxluxnx5Bd96D
 HSl1dijawfoC/vGhy9pkxTXfiGQ/iWeGtDMNrDW58yj0KieKeRk4/k76uzYoJJRJ5XjM3ofOaeU
 TTCl/QZ3M9IVRyCXffmgemKcBhSL6uYrWu/oaxmyJ+ZV/XP1YS/qJAtEKJZ20AC8anZh9Dhx7d7
 IJEKOS950Ra7umHfSMYie+8mJWAJsJqYY33ZIKbzoNsyRMit8dC5025CE6OSjaaFbNZKkdgZKnX
 JR8oGY0Lwsbks4Ofs2AEmPmvXyqm7kpyfckugcDjVF588N5C6+pPedctTqJ79G0/L7kHslm9zLT
 GzucskyDGlxgfjrMgIwEXWapco+ZGpWuxG4DCdIsXoCGEL4vPD+3O0uqYALpZVpXqfUPQ5GtxV7
 rIZbqUtylv4VVs4Qyww6yk+qz2w7hHcGj0+/tCHEGJzBo8bb1+74vI9CS/aT+8mOD14c2BYAucE
 NTkXR882hyvnkEikVkXHGyfSA=
X-Received: by 2002:a17:90b:1cc4:b0:3b3:af8e:ea98 with SMTP id
 98e67ed59e1d1-3b41caeb09cmr37865194a91.37.1796287963091; 
 Thu, 03 Dec 2026 00:52:43 -0800 (PST)
Received: from lwq-server.tail118c18.ts.net
 (ec2-52-12-158-62.us-west-2.compute.amazonaws.com. [52.12.158.62])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b5c798cf6bsm3324948a91.13.2026.12.03.00.52.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 00:52:42 -0800 (PST)
From: Yaohan Li <shunsheng1218@gmail.com>
To: Felix Kuehling <felix.kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian Koenig <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Philip Yang <Philip.Yang@amd.com>, Oded Gabbay <oded.gabbay@gmail.com>,
 Kent Russell <kent.russell@amd.com>, amd-gfx@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] drm/amdkfd: mark destroyed events invalid for RCU readers
Date: Thu,  3 Dec 2026 16:52:36 +0800
Message-Id: <20261203085236.2391950-1-shunsheng1218@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <4311f8c2-0802-4fdb-a3b0-de9925c90b16@amd.com>
References: <4311f8c2-0802-4fdb-a3b0-de9925c90b16@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 03 Dec 2026 14:04:01 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

destroy_event() wakes waiters on ev->wq, drops ev->lock, removes ev from
p->event_idr, and schedules ev for RCU freeing.  If a waiter is already
runnable when wake_up_all() runs, autoremove_wake_function() leaves it on
ev->wq, and free_waiters() later skips remove_wait_queue() because
waiter->event was cleared to NULL.

That became reachable once commit 5273e82c5f47 ("drm/amdkfd: Improve
concurrency of event handling") switched event signaling from
p->event_mutex to RCU lookup plus ev->lock, and commit 34d292d57973
("drm/amdkfd: Asynchronously free events") replaced synchronize_rcu() in
destroy_event() with kfree_rcu().  During that RCU grace period, a reader
that looked up ev before idr_remove() can still enter set_event() and
walk freed waiters on ev->wq.  While kfd_set_event() and
kfd_reset_event() check ev->type under ev->lock,
set_event_from_interrupt() checks event_can_be_gpu_signaled() and
acknowledges the interrupt slot outside ev->lock, and the non-signal RCU
event paths only check ev->type before taking ev->lock.

Introduce an internal KFD_EVENT_TYPE_INVALID state (rejected by
kfd_event_create()) and set ev->type to KFD_EVENT_TYPE_INVALID under
ev->lock in destroy_event(), keeping the previous type for
p->signal_event_count accounting.  Re-check ev->type inside ev->lock
across the RCU signaling paths so torn-down events are ignored before
acknowledging signals, updating exception data, clearing send_signal, or
calling set_event().

Fixes: 5273e82c5f47 ("drm/amdkfd: Improve concurrency of event handling")
Fixes: 34d292d57973 ("drm/amdkfd: Asynchronously free events")
Suggested-by: Felix Kuehling <felix.kuehling@amd.com>
Cc: stable@vger.kernel.org
Signed-off-by: Yaohan Li <shunsheng1218@gmail.com>
---
Changes in v2:
- Implement Felix Kuehling's suggested KFD_EVENT_TYPE_INVALID approach under
  ev->lock instead of unlinking wait-queue entries in destroy_event().
- Save the original ev->type before invalidation so signal_event_count is
  still decremented for SIGNAL and DEBUG events, and reject
  KFD_EVENT_TYPE_INVALID in kfd_event_create().
- Move the type check and acknowledge_signal() inside ev->lock in
  set_event_from_interrupt(), and re-check ev->type under ev->lock across
  lookup_events_by_type_and_signal(), kfd_signal_vm_fault_event(),
  kfd_signal_reset_event(), kfd_signal_poison_consumed_event(), and
  kfd_signal_process_terminate_event().
- Update Fixes: from 74e4071665da to 5273e82c5f47 and 34d292d57973.
- v1: https://lore.kernel.org/r/20261117145406.1092636-1-shunsheng1218@gmail.com/

I don't have AMD GPU hardware available, so I tested this in QEMU (x86_64,
KASAN + PROVE_LOCKING) using a test module that links the real kfd_events.c
with stubbed KFD process/GPUVM helpers and simulated
kfd_signal_event_interrupt() calls.  Unmodified kfd_events.c hits KASAN
slab-use-after-free in set_event(); with this patch applied, all 8 RCU
signaling paths, reused-ID slot/waitqueue checks, SIGTERM handling, and
signal_event_count checks pass with 0 KASAN or lockdep warnings.  Also
build-tested amdkfd with W=1 on x86_64 and arm64 (0 warnings).

AI assistance: Claude and Gemini helped check the RCU signaling paths, put
together the QEMU test harness, and draft the v2 changelog.  I reviewed the
locking, event accounting, test results, and final patch myself.

 drivers/gpu/drm/amd/amdkfd/kfd_events.c | 87 ++++++++++++++++---------
 drivers/gpu/drm/amd/amdkfd/kfd_events.h |  3 +
 2 files changed, 58 insertions(+), 32 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.c b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
index 6e32a892d56f0..a0a24db5c526b 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_events.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.c
@@ -220,16 +220,19 @@ int kfd_event_init_process(struct kfd_process *p)
 static void destroy_event(struct kfd_process *p, struct kfd_event *ev)
 {
 	struct kfd_event_waiter *waiter;
+	int type;
 
 	/* Wake up pending waiters. They will return failure */
 	spin_lock(&ev->lock);
+	type = ev->type;
+	WRITE_ONCE(ev->type, KFD_EVENT_TYPE_INVALID);
 	list_for_each_entry(waiter, &ev->wq.head, wait.entry)
 		WRITE_ONCE(waiter->event, NULL);
 	wake_up_all(&ev->wq);
 	spin_unlock(&ev->lock);
 
-	if (ev->type == KFD_EVENT_TYPE_SIGNAL ||
-	    ev->type == KFD_EVENT_TYPE_DEBUG)
+	if (type == KFD_EVENT_TYPE_SIGNAL ||
+	    type == KFD_EVENT_TYPE_DEBUG)
 		p->signal_event_count--;
 
 	idr_remove(&p->event_idr, ev->event_id);
@@ -339,8 +342,12 @@ int kfd_event_create(struct file *devkfd, struct kfd_process *p,
 		     uint64_t *event_page_offset, uint32_t *event_slot_index)
 {
 	int ret = 0;
-	struct kfd_event *ev = kzalloc_obj(*ev);
+	struct kfd_event *ev;
+
+	if ((int)event_type == KFD_EVENT_TYPE_INVALID)
+		return -EINVAL;
 
+	ev = kzalloc_obj(*ev);
 	if (!ev)
 		return -ENOMEM;
 
@@ -671,12 +678,15 @@ static void acknowledge_signal(struct kfd_process *p, struct kfd_event *ev)
 static void set_event_from_interrupt(struct kfd_process *p,
 					struct kfd_event *ev)
 {
-	if (ev && event_can_be_gpu_signaled(ev)) {
+	if (!ev)
+		return;
+
+	spin_lock(&ev->lock);
+	if (event_can_be_gpu_signaled(ev)) {
 		acknowledge_signal(p, ev);
-		spin_lock(&ev->lock);
 		set_event(ev);
-		spin_unlock(&ev->lock);
 	}
+	spin_unlock(&ev->lock);
 }
 
 void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
@@ -1033,15 +1043,17 @@ static void lookup_events_by_type_and_signal(struct kfd_process *p,
 
 	id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 	idr_for_each_entry_continue(&p->event_idr, ev, id)
-		if (ev->type == type) {
-			send_signal = false;
-			dev_dbg(kfd_device,
+		if (READ_ONCE(ev->type) == type) {
+			spin_lock(&ev->lock);
+			if (ev->type == type) {
+				send_signal = false;
+				dev_dbg(kfd_device,
 					"Event found: id %X type %d",
 					ev->event_id, ev->type);
-			spin_lock(&ev->lock);
-			set_event(ev);
-			if (ev->type == KFD_EVENT_TYPE_MEMORY && ev_data)
-				ev->memory_exception_data = *ev_data;
+				set_event(ev);
+				if (ev->type == KFD_EVENT_TYPE_MEMORY && ev_data)
+					ev->memory_exception_data = *ev_data;
+			}
 			spin_unlock(&ev->lock);
 		}
 
@@ -1145,11 +1157,13 @@ void kfd_signal_vm_fault_event(struct kfd_process_device *pdd,
 
 	id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 	idr_for_each_entry_continue(&p->event_idr, ev, id)
-		if (ev->type == KFD_EVENT_TYPE_MEMORY) {
+		if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_MEMORY) {
 			spin_lock(&ev->lock);
-			ev->memory_exception_data = data ? *data :
+			if (ev->type == KFD_EVENT_TYPE_MEMORY) {
+				ev->memory_exception_data = data ? *data :
 							memory_exception_data;
-			set_event(ev);
+				set_event(ev);
+			}
 			spin_unlock(&ev->lock);
 		}
 
@@ -1218,19 +1232,23 @@ void kfd_signal_reset_event(struct kfd_node *dev)
 
 		id = KFD_FIRST_NONSIGNAL_EVENT_ID;
 		idr_for_each_entry_continue(&p->event_idr, ev, id) {
-			if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
+			if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_HW_EXCEPTION) {
 				spin_lock(&ev->lock);
-				ev->hw_exception_data = hw_exception_data;
-				ev->hw_exception_data.gpu_id = user_gpu_id;
-				set_event(ev);
+				if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
+					ev->hw_exception_data = hw_exception_data;
+					ev->hw_exception_data.gpu_id = user_gpu_id;
+					set_event(ev);
+				}
 				spin_unlock(&ev->lock);
 			}
-			if (ev->type == KFD_EVENT_TYPE_MEMORY &&
+			if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_MEMORY &&
 			    reset_cause == KFD_HW_EXCEPTION_ECC) {
 				spin_lock(&ev->lock);
-				ev->memory_exception_data = memory_exception_data;
-				ev->memory_exception_data.gpu_id = user_gpu_id;
-				set_event(ev);
+				if (ev->type == KFD_EVENT_TYPE_MEMORY) {
+					ev->memory_exception_data = memory_exception_data;
+					ev->memory_exception_data.gpu_id = user_gpu_id;
+					set_event(ev);
+				}
 				spin_unlock(&ev->lock);
 			}
 		}
@@ -1339,17 +1357,21 @@ void kfd_signal_poison_consumed_event(struct kfd_node *dev, u32 pasid)
 	rcu_read_lock();
 
 	idr_for_each_entry_continue(&p->event_idr, ev, id) {
-		if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
+		if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_HW_EXCEPTION) {
 			spin_lock(&ev->lock);
-			ev->hw_exception_data = hw_exception_data;
-			set_event(ev);
+			if (ev->type == KFD_EVENT_TYPE_HW_EXCEPTION) {
+				ev->hw_exception_data = hw_exception_data;
+				set_event(ev);
+			}
 			spin_unlock(&ev->lock);
 		}
 
-		if (ev->type == KFD_EVENT_TYPE_MEMORY) {
+		if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_MEMORY) {
 			spin_lock(&ev->lock);
-			ev->memory_exception_data = memory_exception_data;
-			set_event(ev);
+			if (ev->type == KFD_EVENT_TYPE_MEMORY) {
+				ev->memory_exception_data = memory_exception_data;
+				set_event(ev);
+			}
 			spin_unlock(&ev->lock);
 		}
 	}
@@ -1377,9 +1399,10 @@ void kfd_signal_process_terminate_event(struct kfd_process *p)
 	/* iterate from id 1 for KFD_EVENT_TYPE_SIGNAL events */
 	id = 1;
 	idr_for_each_entry_continue(&p->event_idr, ev, id)
-		if (ev->type == KFD_EVENT_TYPE_SIGNAL) {
+		if (READ_ONCE(ev->type) == KFD_EVENT_TYPE_SIGNAL) {
 			spin_lock(&ev->lock);
-			set_event(ev);
+			if (ev->type == KFD_EVENT_TYPE_SIGNAL)
+				set_event(ev);
 			spin_unlock(&ev->lock);
 		}
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_events.h b/drivers/gpu/drm/amd/amdkfd/kfd_events.h
index 827a2c7d7721b..6ea9a47827455 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_events.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_events.h
@@ -80,6 +80,9 @@ struct kfd_event {
 #define KFD_EVENT_TYPE_DEBUG 5
 #define KFD_EVENT_TYPE_MEMORY 8
 
+/* Internal state for events being torn down */
+#define KFD_EVENT_TYPE_INVALID (-1)
+
 extern void kfd_signal_event_interrupt(u32 pasid, uint32_t partial_id,
 				       uint32_t valid_id_bits,
 				       bool signal_mailbox_updated);
-- 
2.34.1

