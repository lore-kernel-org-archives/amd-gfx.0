Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E832D606A322
	for <amd-gfx@archiver.kernel.org>; Sat,  5 Dec 2026 21:38:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q6fpeF7v
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C64F10E10B;
	Sat,  5 Dec 2026 21:38:23 +0000 (UTC)
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com
 [209.85.210.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F00C410E087
 for <amd-gfx@lists.freedesktop.org>; Sat,  5 Dec 2026 21:38:11 +0000 (UTC)
Received: by mail-pf1-f175.google.com with SMTP id
 d2e1a72fcca58-8dfd7870927so340860b3a.1
 for <amd-gfx@lists.freedesktop.org>; Sat, 05 Dec 2026 13:38:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796506691; cv=none;
 d=google.com; s=arc-20260327;
 b=fZi+TsW8++elquNIu1crzfKqvoMSET+p+/figyhSI1rqclahqpaooa9UTii9Zub4ou
 qLkGguvjlucPnjIA+FYUyASC02Ws9467aivQ5utYbb+za/9rCVZNMNoyxdHf0HZ04MQt
 bxosFrgeGmB362s0aJxVyj4HXCnAJImKFbslu5DfA+jOTI//+UheGLkOwntys+XNa3Lt
 vg5S389mr+mF2g+jNQuKqTeHXAapHVF34jgBl9gQJO3w58lXaVcunD6UwT7Yt2AWl3cw
 aJrmgpwL58IP8dNjGs9/Mkr29IxfouGKrZ+iFgpCKkW5hdsqZS2abXjrB8j5VpSICMHi
 cVVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=E2NKep3YkOSPlzh836+VdZu9K6ZCBa/Jq6hs1VE5wC4=;
 fh=pAyRU32KoSpPOVJpXzR36dACrkDip/Z93OqhSjcZw1A=;
 b=YK8wsN3J9GZtThsuX94B1VFCa0TrlV3C0gAZhBwgM/P1yJUXiZXuerXTRrzAZGoRcX
 6QuoDOP6ZLVcuBNTiX/91kKGcJf4VFvVOP3XSNjNb/5hqKMxfSYhGqx5BNIKFGZKl0o/
 K6m1pv06tXqIjrPxmDWgeVr1ZphyuH6DJR6V+HWU2QPKX597l0AXSHRO+0CQW4yVtjAT
 TvX9YBwWcK3WYihIsVNNzxpfjFgEq0DoutAtwnrEjlindD89cweEe0VY5vyApENmfF7T
 1S/2tKqr2QytrdhETkjE+Os4Rjz3ADw5gh4j4udnP52m6njVA02cYzNUMFbrhKML+jDg
 6Dig==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796506691; x=1797111491; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=E2NKep3YkOSPlzh836+VdZu9K6ZCBa/Jq6hs1VE5wC4=;
 b=Q6fpeF7vuJ7KoInN0p1WdKTjeZCsHmzfSW0v7RowOBxarTMHkfC3G9RQ7U53hXkz+s
 1uIyjfflvtFnAbDKK3qY1OvzMfumUXBF2mvnw6hcPT8KsOrEFiHIhIxn/HwGE8Q41MhR
 3ydcGnnm9e6FuhYyqMdEfiftyjzmmkT9lJSeV8B3QQuvWkIKwRAy6Sra8QREuSsUFbmh
 M21DQWUq4R8jDsIjtIDCKuBiwEzkL3a7LLCPb3J0Erl+TO5Nj8Sm+LcNLE295hPaIKb7
 nZk39owv7VKUEA9JQ+dAH07o9TivfzapBZ+gsxpxSbo5HFea8Ks5Ycn4GCr3XN8FZZPx
 f4xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796506691; x=1797111491;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=E2NKep3YkOSPlzh836+VdZu9K6ZCBa/Jq6hs1VE5wC4=;
 b=UHZX0hqABArTHL8dGMYE7uyeSnXCTHJf+CppNyWLeJw/IgBlBrMbBhXli/esv5CYJS
 zKDTpinRwRL0Te31EiAro67Om/vSboBx2EsQSlKNucXBCreRUr49rqicjnUkqJFzVI8h
 i/TPfGp9NylqlR1Id/zftmdDc8BfSidki1ROxR5tSryyQzDQQTBg+rC7hXCr2Y59wmKa
 mCZ4JFL3Gv29YZSXu3Bzs0HbFJwHadyQOZGNf2rYH5q+ISijTRf3CA3Q06dEOsArdMfB
 oeSHuqWhan1NbbBKYdMJnvgRudTIeJS88abC74cZTTnPmm0CeUFBc2ftYZ7akaOM4bJ7
 vSrg==
X-Gm-Message-State: APuU4Z8/LjYZ8CxD9YaEIPBK4xoGgSyHivzH/OF0pgdiV37dIs09HDtx
 uQxXMUhLfY1MdC3wYyzPdnFK4kpScanKKGtqRSlvnrqY177l7++UWlPLQTQbrY1oZ0EN7yC6wBK
 suTSh6cP8MBlLYm4wTsWAOXLiJYANyfWq2Q==
X-Gm-Gg: AZFdTZcAIjM4Q3EwLarZdvVH3fhwCZJ4oYMkYkvywLrJ80A+0AkpIbMQYykeI04Z8bk
 u7eJZZ6bjQC58uRmdbyzNDbrZuv5NZ8Z5sXszHLfuD5sMDGv3Ql/zkEOqVEPDrkkkzlGvHOZEk6
 E46j5YuQrGLhs+6sJlqTcx1EcmYkCXDNG5D6XCQe/LsKtHMd6dUp2rP89hc2XRA2KUi8AoajFUT
 9BkDdfxZh1nGsB3eFI+ob8XMoLjkduEhKWUGHV+6LnrwjjmoXA/Jz2A8BuTY6wEHhdQXw+uL3tD
 EVZ9F1h1AtU7NH1rHWrDK6OQ+mKjW/1X9JfnoZaR1Xo6kDf6zxHCza9pSqYTrUVn6NqdGcaCEID
 Q6LE2rYXHnXgA0hVLNg7Z1e7sFMxGhkmj2Q9OCXkiCOoXOEVvQp+SYU+lukILo+es
X-Received: by 2002:a05:6a00:13aa:b0:880:78ca:8400 with SMTP id
 d2e1a72fcca58-8de2c86016fmr5767362b3a.12.1796506691243; Sat, 05 Dec 2026
 13:38:11 -0800 (PST)
Received: from 101988054943 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 5 Dec 2026 13:38:10 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Matheus Moura <23mouramatheus@gmail.com>
Date: Sat, 5 Dec 2026 13:38:10 -0800
X-Gm-Features: Aa3M54p7oX8XHXVM7_crs4Y66O88i5rf6TixdTQILW2J3ghozySLXAwkP2thTnY
Message-ID: <CACgGCdH_FTRifNpXS3X3W2jAUi-g1F90seVppPewj7OmRqog0g@mail.gmail.com>
Subject: drm/amdgpu: implicit sync on REPLACE of always-valid BOs stalls CS
 (data for "Explicit sync for PRT unmaps")
To: amd-gfx@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org
Content-Type: multipart/alternative; boundary="0000000000002b14190661e9cfad"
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
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--0000000000002b14190661e9cfad
Content-Type: text/plain; charset="UTF-8"

Hi,

This is a data point for Natalie Vock's series "[PATCH 0/3] drm/amdgpu:
Explicit sync for PRT unmaps" (May 29, 2026), from a different
userspace pattern than sparse binding.

Setup: RX 6750 XT (Navi 22), kernel 7.3.7 (CachyOS), RADV with a
userspace residency manager that remaps 64 KiB pages of per-VM
(always-valid) BOs with GEM_VA REPLACE from the submit path. In heavy
scenes this issues 2,100-7,500 REPLACEs per second.

Problem: every REPLACE frees the old mapping, and
amdgpu_vm_clear_freed() syncs with AMDGPU_SYNC_EQ_OWNER, so each
following CS waits on vm->last_update and is serialized behind all
prior work in the VM. I measured GPU idle bubbles of 30-40 % in those
windows.

Experiment: a local flag on REPLACE (per-VM BOs only) that drops the
replaced mapping without the implicit sync, marks the new mapping and
forces a TLB flush when it is written. Compute contexts and
need_tlb_fence (userq) keep the old behavior. Same Mesa build on both
sides, only the flag toggled, A/B/B/A over a repeatable 270 s scene:

average fps 31.4 -> 32.5 (+3.2 %)
1 % low 7.0 -> 8.7 (+24 %)
frames > 100 ms 52 -> 39.5

A separate 3+3 run against the stock module gave 1 % low 7.1 -> 8.8
and frames > 100 ms 64 -> 37. No amdgpu errors in the kernel log.

The remaining implicit syncs come from BO destroy (the UNMAP of
short-lived GTT command/upload BOs). Recycling those BOs in userspace
gave a further +11 % on the 1 % low.

Disclosure: the investigation, the kernel and Mesa changes and this
write-up were done with an AI assistant (Claude, by Anthropic) working
under my direction. The measurements were run on my own machine, and I
reviewed the results before sending.

I can test this series on the same workload, or share the diff for
REPLACE on always-valid BOs, if that helps.

Thanks,
Matheus

--0000000000002b14190661e9cfad
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<html><body><div dir=3D"auto">Hi,<br><br>This is a data point for Natalie V=
ock&#39;s series &quot;[PATCH 0/3] drm/amdgpu:<br>Explicit sync for PRT unm=
aps&quot; (May 29, 2026), from a different<br>userspace pattern than sparse=
 binding.<br><br>Setup: RX 6750 XT (Navi 22), kernel 7.3.7 (CachyOS), RADV =
with a<br>userspace residency manager that remaps 64 KiB pages of per-VM<br=
>(always-valid) BOs with GEM_VA REPLACE from the submit path. In heavy<br>s=
cenes this issues 2,100-7,500 REPLACEs per second.<br><br>Problem: every RE=
PLACE frees the old mapping, and<br>amdgpu_vm_clear_freed() syncs with AMDG=
PU_SYNC_EQ_OWNER, so each<br>following CS waits on vm-&gt;last_update and i=
s serialized behind all<br>prior work in the VM. I measured GPU idle bubble=
s of 30-40 % in those<br>windows.<br><br>Experiment: a local flag on REPLAC=
E (per-VM BOs only) that drops the<br>replaced mapping without the implicit=
 sync, marks the new mapping and<br>forces a TLB flush when it is written. =
Compute contexts and<br>need_tlb_fence (userq) keep the old behavior. Same =
Mesa build on both<br>sides, only the flag toggled, A/B/B/A over a repeatab=
le 270 s scene:<br><br>  average fps        31.4 -&gt; 32.5  (+3.2 %)<br>  =
1 % low            7.0 -&gt; 8.7    (+24 %)<br>  frames &gt; 100 ms    52 -=
&gt; 39.5<br><br>A separate 3+3 run against the stock module gave 1 % low 7=
.1 -&gt; 8.8<br>and frames &gt; 100 ms 64 -&gt; 37. No amdgpu errors in the=
 kernel log.<br><br>The remaining implicit syncs come from BO destroy (the =
UNMAP of<br>short-lived GTT command/upload BOs). Recycling those BOs in use=
rspace<br>gave a further +11 % on the 1 % low.<br><br>Disclosure: the inves=
tigation, the kernel and Mesa changes and this<br>write-up were done with a=
n AI assistant (Claude, by Anthropic) working<br>under my direction. The me=
asurements were run on my own machine, and I<br>reviewed the results before=
 sending.<br><br>I can test this series on the same workload, or share the =
diff for<br>REPLACE on always-valid BOs, if that helps.<br><br>Thanks,<br>M=
atheus<br></div></body></html>

--0000000000002b14190661e9cfad--
