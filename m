Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EEB5606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 22:16:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVbKkEvk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E553610E087;
	Tue, 15 Dec 2026 22:16:53 +0000 (UTC)
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com
 [209.85.128.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2744A112358
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 22:16:47 +0000 (UTC)
Received: by mail-wm1-f43.google.com with SMTP id
 5b1f17b1804b1-4bc1c346855so13113505e9.1
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 14:16:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797373005; x=1797977805; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/9TImYqJU22HIXV3iCjIIfzu8jvYLZ/oYxMMXKI2UIk=;
 b=DVbKkEvkLdZDqeYf7mv7lmDZ6fERD3DEbq2kHAS0MUgYCOimVyp5KcaTkpqCAJWfOK
 UPtCL7YZyipab3Nn7dih9cGVVnYKGlnuUiIGs5wmAWikctxbF/j2MK6hAgz6ji/1Cxp0
 Xij2TQdlIwluq4+hiudsVYR1HT7xxrKmabW1fH1qGtNW0TvfXU9O00xnx9IGv3/ZUakO
 alJGqhNkFHvtJd+2CymaNxtl7mE5gledkWYl5Oryiay+TePACNzzNWbRe/ZI+wv0Phtp
 z6ImCBTZGJIbcg/MjtjbPlJAyHrJnhHG6e76SjjxyMz7Vd/ox2lx0IgKEU++5MB9Q3St
 EyIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797373005; x=1797977805;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/9TImYqJU22HIXV3iCjIIfzu8jvYLZ/oYxMMXKI2UIk=;
 b=JaNJj6hMqtVDmDdBjHet4cT3DNuuGVUpzjmozkZo7WNh49HclFJYRrsce2zbfta4NS
 DZ6TL3l82hJ7cckDZnK8gfJb9POfX4eX+5B8J/bAjTU4/0rFf3pSU+XnAxHfiLdiE47F
 fkmkPoB9YpR2JigHay6OhWr7uUajMtkJWxuVUoz6z+OlsHFI6YePhozQN01KV0bgjn6O
 DmpW5Y13wDcWSb2S90DjKmu3vxcaPKj4G+S2OP65+KwQrwUMMoe2eU5G8ctoA2JgLVUo
 IGsm5ZpFmUahlPisQd4nMsKHGYazni9bghvr+8HE6rKkdKd5dJUCgyhQ5J6nve4jNAat
 xxZA==
X-Gm-Message-State: AB4q+uGp3sNZSXONsx+MHVr2BizDBaWewQdy5i1hnVdxQsJ3HQdIoLcd
 9NyBO+KTRZawo7t2P9iwHe8HrCs7BpcK/BVjZeVuM/j5dxQp2iE+Kt2s9t+ogiQ=
X-Gm-Gg: AZFdTZeXbFdsNpApxXYOCdDKFSL9ER3+HTS0BarzQs/0EA7/sFqYDKg6ZXfZJwRu2wb
 c9ETcdlS3lAHTc7LmtNctdWapAJL0mVx0WK/6i91rBJirVyG6UbDeDx7pnXodwiw/nqpToz84se
 QJoeBPxoJTuOvMe5F9yLqsr4Iie9KyWLLegNYvzIXB4tbntCuvTzLcPt0bAYPO6M/pJnR9oRn7v
 nd0542LTUtaGsVJ6t277Vw5Plep9sZInfLlQ3QHMcAaoqVjQkzVFb6VhouAtT13UPQmt0/CCp+C
 IY6eTT+hJ+cUqSlXXsmf/Vp5CT6NCt+Ym1lG9zgIRgj7GtImusde3QpwiCJDa3c58h+eAVbECcK
 JvsaOoVr/oV/RisJKdN7JPsBq4GsLk/UvwnCGAqBX5VGSbSOx32y2hZmj8NGWaexe0Hnsp7735E
 qddQjZUqnQUa5E/0KAej7EARrMtqYz2jMEbp3BcW/HRNRqbBMGoONilE5+/8CQjWc+x23paY+o4
 j5rlZtmf2ERpO/594P0JOZTl3IOChpGFmrPZ9DuUgMunw7AEXEu3TwDX6XERGe9AhCycHBgT+4u
 /d28ycEvybrFJX9ZRX+qb6RNEWvayMOnDpvtdUMusHknfqzcdEZB6cKfNi7IN5SsR6XQLSu+riv
 uF/DB/eq/NTRLLaMse4213F1Dwuxcdu2oajCdV7nm4K3F8g==
X-Received: by 2002:a05:600c:64c7:b0:4bc:e426:9550 with SMTP id
 5b1f17b1804b1-4bd936c6c07mr6770935e9.26.1797373005483; 
 Tue, 15 Dec 2026 14:16:45 -0800 (PST)
Received: from sylvain-imac101..
 (2a02-842b-2200-1001-c9dd-c326-70d8-6cda.rev.sfr.net.
 [2a02:842b:2200:1001:c9dd:c326:70d8:6cda])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd93490ebdsm5604205e9.3.2026.12.15.14.16.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 14:16:44 -0800 (PST)
From: Xavier Payn <xavier.payn@gmail.com>
To: amd-gfx@lists.freedesktop.org
Cc: Alexander Deucher <alexander.deucher@amd.com>
Subject: Re: [PATCH] drm/radeon: fix garbled LVDS panel on iMac10,
 1 (21.5-inch)
Date: Tue, 15 Dec 2026 23:16:24 +0100
Message-ID: <20261215221627.11162-1-xavier.payn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CADnq5_NwSaxfsPrSkhYapEuYitTmz-tWQARLRz8Dr2gw=rZu1g@mail.gmail.com>
References: 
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
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alex,

Done: v4 posted, moved to radeon_atombios_get_lvds_info() as suggested.
Note the EDID cross-check from v1 wasn't available at that point (the EDID
is not read yet at encoder creation), so the guard now relies on PCI
identity + table fingerprint only. Thanks!

Best regards,
Xavier
