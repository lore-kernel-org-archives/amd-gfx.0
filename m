Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E462606A31F
	for <amd-gfx@archiver.kernel.org>; Tue, 29 Dec 2026 00:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFPVbyFf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E945C10E6C5;
	Tue, 29 Dec 2026 00:51:16 +0000 (UTC)
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com
 [209.85.221.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6BCC110E6C5
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 00:51:11 +0000 (UTC)
Received: by mail-wr1-f54.google.com with SMTP id
 ffacd0b85a97d-4efc9afdbe8so3481330f8f.1
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 16:51:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798505470; cv=none;
 d=google.com; s=arc-20260327;
 b=mlU0QbSelse5tAfzFtEDY09+W92ZQcH23AgacsXZGuJZ8p5IWlWbeLOIQJbs23qIyn
 KAZzdhCi3qIUW06k/zBYHvQ8ChE8rqCSCjlZkgI+c+DJKANVTmqYyhgp0NtLf/2A+k8M
 Gu0epDuUFYxJn3NO8g1dcLnp0L333eXW5fQNxuo7K37xlHXpKjRoqnyuq9sOQ8CzGLMr
 9mVeDMerXgYFmGyY5D4wwluiAyLu+cUB6NpgK/BUWP98wXrv6XbPgHuafn3DqWDTMxn0
 zH558hhp4TIhEPK292GC8+ok2j6LEQU2UaZIIK5aSAc6NULXWiuyGSjRSGPnmC5p/I/Y
 f5fQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=SSjPCssOWtQOxx5lu16JOrmNV2TJSnHjGuk21bV9r7o=;
 fh=VqsiA9Kv6GMp+fYh55qOdoIriC1WVrreLMulTzYCOK0=;
 b=OizbernXEXzLnitKZsTbFZ03TCHPf+vQctqCILbg4IPuLWDm/bxTKbUSl0D2PrN9Ow
 NJW0C55DDqotsq5AUmz9XhFxcQyEtuQ9TUN5X70YBtign9zp6clLMbt5gL7g/5ENyanr
 YHMxGUFbjl8kbbnWeupN1PInYYJCglPZUOjG7/ZFYr3Id8DAc1/80PffJ8li9JHN9Akg
 EMyUQPfY8568Zosf6MxKRFvVDYc14KhT5g6+ryvaecLR7RA+paP/cR+eaW50+Vhf0jAC
 qBdCg/bGY1JYenub8UiQ92k6S23E/prCxkIEbndbb8cqL0ydRhi5nDf21WwksLVybGQ/
 TJxQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798505470; x=1799110270; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=SSjPCssOWtQOxx5lu16JOrmNV2TJSnHjGuk21bV9r7o=;
 b=iFPVbyFf0vniZcrpIG4NRW2lbjsjgZFyePnpFJuBssyZvVCbL6DlvlGDWhISHy9BUa
 NwI2/enN4hsZ2fTwBxf3eHzvyar5dciSby46GyYejzpZ6gAzOiMSFuy5kTw4F3hOGHK0
 kMu/d3TvP7eRyktCUG6NMLHYLaAa3S1tMaj0/oK52cTGqNVGhzcoiIg2CPajnxY9jHWi
 DTSgjSTVXbC88fk4K6TBPAtbeqsZaXg4HMBYuUR1aSbZSWP/93WNOBo0ZCS3mI+/FyXQ
 h9EF9A41vr4lKE0AqKhivyCqoPv+xORAaeyS8IP8jGuNbNrLOUEQCUUwU9KvupSuT/mg
 3+WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798505470; x=1799110270;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=SSjPCssOWtQOxx5lu16JOrmNV2TJSnHjGuk21bV9r7o=;
 b=jbh7QGzUtgiBGoGDTNtycO2m2CNdyy+KNDpfdNk/7EV9cjVSSaEfgnzTGrwZVmmUsF
 aO732nbLwGgXfzHU87HN1dOEi9sFlbQ8B0DWV5ylsc9Fnt753xTeHg7BIErlYGmtXPmi
 l/pFx9eqoXZbbTy/Ftbivn051NPgNGM0eLDPxZGUqxreha6vXCKpmHn3kI1tTBA9LQQa
 tfUQ9UaozPNoNmx9DqXHv3ULAam6fJy0W36gZ/CLkBiT2tImziSWj5uVssAuo9jxF1Xr
 3TbWhyUDnL90Ia3HJOPiWZaL4mf+lbSUcWTUsJGP4m/KXMd+YSmxCP3JVQ8l2XfSAkW9
 IgnQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE3OM2SokKvvaGdr03TvQFNgGu99Zkc2kQfnJSL9zbF5ULITMKV2qR9N08Ka2tgaFG/g69KlCjs@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE+M8Wa0w6LkAi1lVcD/ilmxVH4yE78n6APKldbI//0PyUYDDY2
 odhyPdmWNBX00RMEDFnuzVF3sp5qUI2curtypA5HPaomRYW1o9yRPDcuHRrvvIRcwrQXTYY+vcr
 du8LHWs/IQ7eD+6uGiGWQBh53zfHIpXw=
X-Gm-Gg: AZFdTZdRUxcxfnZSK4Dqh0Z9fquPSVsJmxDs0Udkn/2aYTJpygcd9ZmWerBSE+pBAsy
 b1MrsUVDGqH3m2oZAdYnWjnqrSJu1OXKYdTej2zCZD2mUg5Q5XCB22GanU3xCx7GUQXvMrqa/ee
 Mlw9jHeIoqTV8y2zxzQjQ68sbj6g1xI/Es0Zx98vRgsmXFQXeAuAuYvgLkKnYxFK4CNUDSal0rZ
 vCiNsGvlE+f+8f3MGcgfKg/+dzbOkzEejD9BhmZQmlNqvs4ZKuu7kOrsHrlH4b9HnFQ+ZwuZgUh
 63QYaV3JxwjWnzIElnzboGzmiCeTIY8o5lArKlgwhevHEyzW7MSE77ykwdApXsimHs1TUAegH4z
 NvYqJahelkF+4KocBl8VKfwSyuFXNurs/9lqpLvxwk+AQ9RtDc9R/9lrfc2FYTp3EzseMUVD2vd
 ciK9CcxCMK5sQe00rQAQuAuYRcdHmjFPPKTQknyQ==
X-Received: by 2002:a5d:64c3:0:b0:4f1:62d3:5d0c with SMTP id
 ffacd0b85a97d-4f162d38a29mr11229441f8f.1.1798505469461; Mon, 28 Dec 2026
 16:51:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261225032700.373286-1-gyula.sbk@gmail.com>
 <bdb5fd0f-9628-454e-9251-d9060d286552@igalia.com>
In-Reply-To: <bdb5fd0f-9628-454e-9251-d9060d286552@igalia.com>
From: =?UTF-8?B?R3l1bGEgU2VixZFr?= <gyula.sbk@gmail.com>
Date: Tue, 29 Dec 2026 01:50:58 +0100
X-Gm-Features: Aa3M54r2eNf-zH3M5GjUISw0KMmKaWgKgXmz6wztaMCodvmy89Px92bq-Jb-Myc
Message-ID: <CADpv5=39s-6Uz1pFEpCNmpnfg_+JQxs5-V7EyfGi2Fpwu_Uekw@mail.gmail.com>
Subject: Re: [PATCH] drm/amdgpu: bring back the bo list mutex
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Simona Vetter <simona@ffwll.ch>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, stable@vger.kernel.org, 
 David Airlie <airlied@gmail.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-1.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 28/12/2026 09:43, Tvrtko Ursulin wrote:
> Can you a include the call traces of the two threads hitting the
> race?

Here is the KASAN report, trimmed. I'll add it to v2 as well.
amdgpu_cs_parser_bos() and amdgpu_cs_submit() are inlined into
amdgpu_cs_ioctl() in this build.

  BUG: KASAN: slab-use-after-free in hmm_vma_walk_pmd+0x17f0/0x1e80
  Read of size 8 at addr ffff88810ac69090 by task cs_bolist_race/160
  Call Trace:
   hmm_vma_walk_pmd
   walk_pgd_range
   __walk_page_range
   walk_page_range_mm_unsafe
   hmm_range_fault_locked
   amdgpu_hmm_range_get_pages [amdgpu]
   amdgpu_ttm_tt_get_user_pages [amdgpu]
   amdgpu_cs_ioctl [amdgpu]
   drm_ioctl_kernel
   drm_ioctl

  Allocated by task 160:
   __kvmalloc_node_noprof
   amdgpu_hmm_range_get_pages [amdgpu]
   amdgpu_ttm_tt_get_user_pages [amdgpu]
   amdgpu_cs_ioctl [amdgpu]

  Freed by task 161:
   kfree
   amdgpu_hmm_range_free [amdgpu]
   amdgpu_cs_ioctl [amdgpu]

Task 160 is in amdgpu_cs_parser_bos() and still filling its range. Task
161 is in amdgpu_cs_submit() and frees what it finds in e->range, but
task 160 has already put its own range there.

The NULL pointer dereference is in the loop that compares the pages,
after another thread has set e->range to NULL.

> Which fields would that be? You mean moving the local state from a
> shared object into each submit? That would be better in principle I
> think but without doing it I don't know how backportable it would be.

Yes, that's what I meant. The fields are range and user_invalidated.
Only range has to move into the parser, user_invalidated can become a
local variable once the comparison is done under the lock.

Each submit writes bo_va as well, but only with the root PD locked, so
bo_va can stay in the list.

> I assume the userptr checks cannot be moved a bit lower, until the dma
> reservation has locked all the objects due locking ordering issues?

Getting the pages can't move, because amdgpu_ttm_tt_get_user_pages()
takes the mmap_lock and that has to be taken before the dma-resv lock.
dma_resv_lockdep() has the same order.

Comparing the pages takes no locks, so the comparison can move down into
the second userptr loop, where all the BOs are already locked.

> The problem which I think predated a300c90f0090 was what it one
> userptr is on two bo lists. Then the userpage_invalidated check under
> the bo_list_mutex but *before* the dma-resv lock is/was also racy.

You're right. It's a separate, older bug, and the mutex doesn't help
because each list has its own. I could reproduce it with three
submissions of the same userptr BO:

- A gets the pages and sees that they differ from ttm->pages. The
  process replaces the pages before A has the dma-resv lock.
- B gets the new pages, stores them in ttm->pages and submits.
- C gets the new pages too, compares them with ttm->pages before taking
  the lock and sees no difference.

Then A gets the lock and writes its old pages to ttm->pages. C gets the
lock after A, still thinks that nothing changed, and its job runs with
the old pages. amdgpu_cs_submit() doesn't catch this because the range
of C is valid.

In my test the job of C read pages which the process had already freed.
I can send the test off-list.

> Maybe in the light of this it would make sense trying a proper/full
> fix to see how it would end up looking.

Yes, v2 does that in two patches, without the mutex. 1/2 keeps the range
of each submit in the parser, 2/2 compares the pages under the dma-resv
lock. Trees which still have the mutex should only need 2/2, but I
haven't tried to backport it. I'll send v2 soon.
