Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BF4606A31F
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 09:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mascha-me.20260707.gappssmtp.com header.i=@mascha-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ch2/zsAn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0400B10ED75;
	Mon, 28 Dec 2026 09:14:59 +0000 (UTC)
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com
 [209.85.221.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 65C6710EAFB
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 09:14:52 +0000 (UTC)
Received: by mail-wr1-f47.google.com with SMTP id
 ffacd0b85a97d-4eff2ca98bdso3002861f8f.2
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 01:14:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=mascha-me.20260707.gappssmtp.com; s=20260707; t=1798449290; x=1799054090;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=Zj0gsCc2vimHn3FR9+F3dEtqADq6AehzTpOVek2QApk=;
 b=ch2/zsAnNhnpp6s/zSMnYU8mPAPJa2/C+N/Pn3NcfJ7wzPlYR3nMyXqpjtkt8wf9bm
 Un4Bpf08FgzetmVQl8yoDl3ukL8QdtA0oZQ4ENeT7vtIN7XEP6G2d3i7qnq7yMC/kBnN
 txTdz0XUnC12WqvfcpGRKgQyV9a5h+SrC+/0qozv0SVnnrpr3nlccLmYeD129daq87Au
 841kqQUjvfqslucwuqkju58HkUclhXUKOygE3/zbDYIf1UDL+u9VsZ+P31yGnuXkm7P/
 RkpEWObFHDvKC1YJNJp4pnoHRTg7sUw0skV77APn9Ly0NHh5gZ9dpCG9qIIU6s+byfMx
 sCPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798449290; x=1799054090;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Zj0gsCc2vimHn3FR9+F3dEtqADq6AehzTpOVek2QApk=;
 b=SBn9cAfNTkV4KjGgg5XOZYoEq76rBMP7rFLqPUzM1IZCn3yR/JEZ9Xh0AXLWkUILr+
 F/rviZGitltW9xxKLqb5+Y7CcZcHHXM26AZrqq2+BHUDg4sbCM00r37XSV3EA5QWDfX/
 nVE3NcG5C1sqPx9lOVdMKxvy/deKl8awoGB+V6HF1MFvWezLfMalfW4QA27nZgSHG3Zk
 +CHnTND+n6skQVumMdeYVG2H3loWGKG9YZ28VkcqczsOyBtcLcuLFPgaynhOzwfNRzoj
 ucsUArQz5G+Jg9axYfzwSEO4oQVENyOWy9bbuSqefvztCLFCgsbDxB5nH+gsYF3RxRuf
 lpzw==
X-Gm-Message-State: AB4q+uHi2E+iypksPZAHVVKsdJ+RMISVK3LjhjO0Lr7oBSxgOh2CXSBS
 2cS/WzPeJ3nJt1hol4tA6bVDh56P27Y2ScFdXKQrAf2wapmuiMDIMEP3e7Xb2lz+gj/QuaEhlMX
 IJl8hQjM=
X-Gm-Gg: AZFdTZe7SRYebS2krWKsEMT7M21e9FXBXfZVCjJoTMaBqnP/uFVZtVQ5/p3p8rLSEk+
 ytKpj9AK6md7AldL8M+uoZKFXxHC5EX9FIQNcekUnrdq3cdvkjUCmQDGrfFjLGRvxt7BF7HcCb1
 GvV/OyV4SQLHQkcvvcBGZZdWvk8J8KpiItkCpfHYBO2qjMzQelAjEWNRL5hH6e8Jl+8+tTiexwE
 e00pdRMIXyRkBbSpq53M8CpPZrK53WPPLbj2TaYmvaiYyjsU85kD7ObcusawZLJ8sczGIcE/Nc0
 YIQEk0t+U0kOEmQt20I3r5FCq7B9L9FT43y1TuYinjhF7CTwtgvRoh6aX8pF6GbVTH+m6DDDcv/
 zDrb7gYIhI5hLEV6pkQemP7jHhPcgtscZYaRkV++f+HgmwL8rv6GTwwYgbNOIr4iSBsEOiS9fTe
 55wIjtSGU1l8UW65J8qZ3+Lc5bhhiU6/csyn6xHPk8vy0hhsdT5nlNn1FfRokGPcjHB2m4AGlUp
 DltYNvecnXFgNUTpvnEIt8jIKwuCz/ThAY6vcuqVe7U+eVBsh7p809UadSmTEJY0atX13GJOdze
 t/pQftu/K3Xp8bfgaavohfKyR6SfO/MD5qMQmN67I2IhBPU2JZbbZTL8dMp0MUJ8zsh8HmjCFbC
 F+GI/WQ==
X-Received: by 2002:a05:6000:178a:b0:4f1:3630:f725 with SMTP id
 ffacd0b85a97d-4f13630f810mr31945627f8f.47.1798449290496; 
 Mon, 28 Dec 2026 01:14:50 -0800 (PST)
Received: from kif.tail5b3497.ts.net ([185.103.226.59])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4f13c5eb94asm31765108f8f.43.2026.12.28.01.14.49
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 01:14:50 -0800 (PST)
From: Martin Schaaf <martin@mascha.me>
To: amd-gfx@lists.freedesktop.org
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Rodrigo Siqueira <siqueira@igalia.com>,
 Alex Deucher <alexander.deucher@amd.com>, Alex Hung <alex.hung@amd.com>
Subject: Re: [PATCH v3 0/2] drm/amd/display: Don't keep interrupts off during
 the DMUB wait
Date: Mon, 28 Dec 2026 10:14:48 +0100
Message-ID: <20261228091449.2377095-1-martin@mascha.me>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798447476.git.martin@mascha.me>
References: <cover.1798447476.git.martin@mascha.me>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Self-NAK, please don't apply v3.

The new end-of-wait check, num_reported >= num_submitted, breaks after
an IPS2 exit: dmub_srv_sync_inbox1() reloads rptr and wrpt from the
hardware but leaves num_reported behind, so a notify-idle sent with
NO_WAIT before IPS2 keeps num_reported one short for good. With
disable_timeout set, as on DCN 3.5 and 3.6, the wait then never ends.
Found by the Sashiko review.

v4 will also end the wait on an empty ring and add a test for the
resync. The question in the cover letter on the notify-idle gate still
stands. A further one: DC reads and resyncs inbox1 without dmub_lock
(dc_dmub_srv_notify_idle(), dmub_srv_sync_inboxes()). Should those
paths take dmub_lock as well?

Martin
