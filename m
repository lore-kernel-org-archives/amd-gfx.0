Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BF0606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 08:26:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQoQJ+Gw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5836410ED5F;
	Mon, 28 Dec 2026 08:26:42 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FF7E10E320
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 12:26:56 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4ef78b685b8so2736137f8f.3
 for <amd-gfx@lists.freedesktop.org>; Fri, 25 Dec 2026 04:26:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798201615; cv=none;
 d=google.com; s=arc-20260327;
 b=kfMTia9M9Zx2wz8LVh21o+M8huszxzrTUS28ObUAFuGFmh6OnZegEbv+tJ6Zk4x8KV
 6OQm9g5ybWjRJQjif5FjdvZJFfR3GzwFHc/6QZHe13uD3IYU0Q/lbPyCL0xmhUy8CkHJ
 pSo8/Aw+7xwdcrfbHIYCIIjiiK/0THj/DA9GsgAW292ZFx6Qgs/khNJTngfiVqPx5nEC
 3qN3iIQtR98zOZKJ5GpT4oRIwcMZuIW4bsHdua3RwIEinUG6Ub70o0IpiNrBoOj+N/Cn
 duNKO4TEGzg+DdSgnMhg4WcdeIV1USqr9MnCssj1iD+Msutiiu+lrlhof3D+UpHY+kF2
 SCCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=s3QHxbnvWLghJLaP3GcHmiLqnil1NgStD2QYFblEY6s=;
 fh=tQf3f0en9ZB8KhXb8NoCLotfdVr+hy2jN4SeZTjc0oM=;
 b=M9LWHiw5OvOskD2lsoDJOVcicgF0ZFA3MiORvmMmby96pE0yLUIvknDX9Ug1cOQ8zr
 vKsMHoea+b8BMOB7YlEFSW/Z1R9gyvx+T0mjNJTVp4Hrgm/YJl4t8UhBFQg8rUFptgPl
 lXYcGZCRczZX7+j1qBkzYgJS4o3UGOwiHdctPUHSo97sEJqS0SvNnvgDPBIhUrsrX5X2
 chrPWiKXxjMe/RsJg3/dpULpdT3VLJ/A+/D14Y2Dg+zWcvatRDYhal81O4TaTS9vIjnF
 lWA9lXdUHmVktKHXdJkbMSHmjP8UiMUU5ko+W42lkPJU/AHSun8KhTie18eZexJwKBdI
 8DzA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798201615; x=1798806415; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=s3QHxbnvWLghJLaP3GcHmiLqnil1NgStD2QYFblEY6s=;
 b=rQoQJ+Gw35lopAAcRntqs+hpruytY4kIEk1EXM6fnTF4WMMlhFHUgQSUKCAtgfdPcT
 Sj6MW77uxe7bzEHNSbg0CYPn9vh8A54ZHUKDQbK356CZtU/rTS4Uml4gTKMKqR3kq74w
 YAZU0twW4L3lVGJNKXAGU8ruQkvPeV6tq0hvvUyLElMZ3GF+PJCjhec5MDWnzDIQYM/x
 uYh2ZmIlQ7VaT6cFMwufl2ipqjOu8zadTFqL/GeOnNCWZ1/sqY0usqotjmZ2uKja6IlT
 z8HWOVFy8hA/UCVWXDPuEQMIzt56UN6Gzw8U/O35pb9NX45/X+b1d5yEVeKhQ99bxNB/
 j3xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798201615; x=1798806415;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=s3QHxbnvWLghJLaP3GcHmiLqnil1NgStD2QYFblEY6s=;
 b=c4jbuqyLzeIVb0ZN/LtK7DLBPgYs3w/Vf7lPiAPOlZ0JvPscEmESDMOeYZJc+2cFEg
 UUCaubyWkVvPA1lm3ozm77SDAivlEYItdQOApApgrvUacB4d+pbtcPHEn1VVoWNvK49a
 e0klBoaWbZSYWe4OMHXuEng8GRgiYmAjLOV+BWusmfhezQJ2yYNCq/d9QTd6DYpnvMhn
 LWdwHaq+5HO4Z2D8NATolO0gfLGIfP3wxYfKUeuwoBNIHdnUv58qtgvEZDI/MlnY1jt/
 CwKuN4tP8Ca6FFSNSPRTzf+SDxQWYE7KldaI1gt/czaxLDVEaNAr+emOlhOPAMpteT39
 CUwA==
X-Gm-Message-State: AB4q+uHinodXcEdks+K8RTIrmGBCBeaZy5tO7KBAQw3Ao15EYuugkgbq
 C8QszNaw/r5sRGubYZgIjYcAvbahlIOgBA+wVyhZiitag1L7oL1YFMb/4NJVDl7wemGVJ+2DgbE
 wzHCPlr4uZjkEV/pD4lzp1nK+zP9rxQ4=
X-Gm-Gg: AZFdTZdQQO7d50uv6QCI+TDIwgHj2SFLcKoi4Owyzy0W76By65LyCxqBiDkqUXtWq7O
 dnYcqUViIP2nbQHd1XBvglqMJTtsJhDojOt6lLQRs2u/bIG0ptvVLV4itdK6dhOxKptM6rRCVKd
 eSfYD09sQy411dPhSyrWJclL1hAcAg+hg3wT17QAIwHUL1K/ciwBYAMeRU+eQWrRhH367hHJxUE
 v+p+UErG6GG7SX4r0zA5yEWZAD0GiimN+DWy8RVQfPGHAnFLTNpXdTaMYWBNeXTqnKVfYOCFvA+
 JppykNo9djfW3yQi6h8V24+ZRdCTxB+0ZOj0wwsG5aQ88GaeNNnulaiqapIAw5T9Wb634EmvAaP
 Ff+4hmfwfgPbypBpSJ31V1FZbq+VksnjK+OMM40AlTNvE5Urcwo3CI49DUkoxHJwc565C8uEN0n
 s2qQNcQZdg9azjpV8=
X-Received: by 2002:a05:6000:240f:b0:4f1:5b83:6e2e with SMTP id
 ffacd0b85a97d-4f15b8370e1mr2107162f8f.6.1798201614528; Fri, 25 Dec 2026
 04:26:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225032700.373286-1-gyula.sbk@gmail.com>
 <sashiko-outbox-288127@kernel.org>
In-Reply-To: <sashiko-outbox-288127@kernel.org>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Fri, 25 Dec 2026 13:26:43 +0100
X-Gm-Features: Aa3M54qFvWRvUJzXyVt1P9h_oK-H7XH5MQVo4GBzeo8cNUDM3bDHySw16nY2BtY
Message-ID: <CADpv5=3ZCLmo-R=w346VB3Cu2Fz0d=OdjKS7ZrsST=8_t_Xmpg@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: bring back the bo list mutex
To: sashiko-reviews@lists.linux.dev
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Mon, 28 Dec 2026 08:25:40 +0000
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Should list->bo_list_mutex be acquired interruptibly here?

Right, the wait was interruptible before this patch. I'll use
mutex_lock_interruptible() in v2.

I'll wait for other comments before sending it, moving the fields into
the parser would make the mutex unnecessary.
