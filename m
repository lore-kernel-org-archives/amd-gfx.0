Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9BCA606A334
	for <amd-gfx@archiver.kernel.org>; Tue, 22 Dec 2026 08:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lYL2Mv+H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 11FA410F840;
	Tue, 22 Dec 2026 08:35:41 +0000 (UTC)
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com
 [74.125.82.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0E5A10E8D5
 for <amd-gfx@lists.freedesktop.org>; Tue, 22 Dec 2026 02:26:04 +0000 (UTC)
Received: by mail-dy1-f177.google.com with SMTP id
 5a478bee46e88-389c0b3ede3so24035eec.2
 for <amd-gfx@lists.freedesktop.org>; Mon, 21 Dec 2026 18:26:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797906364; x=1798511164; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Xi3lrLaWIU9G6HPh0olZqMZzSnLUx8q34/tNSFL1u+U=;
 b=lYL2Mv+HJR0/9wWHz8OR2Tfvt0udkeUahMqsPoEkryK5Z0BUDJ8YqjfARlp4IKYFBn
 RcfAfWYy0yU6quSqa/7MlAbjNM3ry5Fjs0VSycN+GMCTV4FpEYxKETaTLg6oHh6QKv9Y
 jdTIOZbUR5c0IPRH2dQUFDTdMwDDun7GlcY6BSL4sdCPz2h8KAKyBnwZztDBGAwAL4oS
 Ri0mV0dHPfBrFvVgvKmdp0m4hJMoOHmRs//NJ+OS0sbqvsyirWPDafIodKIZN3bMGygZ
 ZRhMElP4ruDJwvbWMUjnOnRR5EGF0c2I3EIcntKPrTGxmaUxUoHrnexbogCzQ2mFTqlj
 PdeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797906364; x=1798511164;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Xi3lrLaWIU9G6HPh0olZqMZzSnLUx8q34/tNSFL1u+U=;
 b=IBP7LSuclWR2dom4YkPQ8XEDDKUm4dEogyQfsEWBm6eqlEkpkZ8kT/Y7EttyMUhBi6
 zxHY1Hvu2e+eRx0pIfOZsqgYo54OCppOS5QFwaGKFOL6HJrNhgGNxAinMs9M6YKWYmEi
 nkmcsGJJNSqsjrIu+z3ZkiPnw3Ge8vcbPGmMk2JFsusu4MjC8xbgJHpKAlOnrZ9VC4t7
 muCLHAH5XsX3FwUfs+q0PYKufahCEBY1KynUo3YexFTKHSbhzMj5Ix8mLeN8ry87S517
 ON0Ybe/g0GFPMhHN2kGEqvQGgV5NNDz8cOzpmj9bQmfPE+SyEyb6sjduYLxThTrZpNH9
 EFZA==
X-Forwarded-Encrypted: i=1;
 AL+hErFdEFU6v7G2u+6EbHMrn/lhCFa8Qh8PfYJUy7ipXiGHc4/KX1yPfDm72aQJxYWYyczt3N6oTySS@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGA2yX1ynSX5Lg0CmW1L3NfEKlYpAnMQ37ZMbqiagQtI/RDuwMR
 rwKCAteWtMULTbZY22ZWWKDfNnjPWTB4f2Tpz/uHSc/6/nV6pXquYCSe
X-Gm-Gg: AZFdTZeEV37WVmo2wFIoaMXA/u/rZ6fJWpnrHM6slGrjzBuc0OEyNJ8+VI1ya7D00N4
 lX+je8VANICwNRVVEAp6Ia3GvuPj2ENHRrqcYzf0DR+OLb+6Ua6XNkVgV0pr3Ldts1JlnjKJPMf
 F9onc0lliEb2oLF6OvFYpxbJ1beDIs4YbzcyAl6EGynZvUiweywLMeA0IKTtpCSF+Y3W8B7/SNT
 gHSwuoXmaL8aCRYnrX2KbJV9d7kP+DjokiJbUPOX2TWBpJk6Gezcn+sP+drbo2v/qgNyWssTzq8
 j2bQO12fpLdbkVPTP+SRd3jwoNBBR1savXJsEifl5j+UHbe9euJ/+RpHHZikOuZXJDWKth1shNN
 bXk14AwPXL5LRXUyZHf/ayaeN9BHFo0j81gT/q4kqzGniFfQd5etNF6+2u2SenqoMzeR2uBGcdb
 TV2zlJZmJwjkrvyfqa4Xk1T+r5g92n/ZaDZeZo2iCo5TRqnVMfzj0OXWk6vnd7z1LhmxHQf6QYS
 K+tp4GWIWrzLfKGK9PoRVOPS4iUZ3goRQDPsnZTbrYSokY42LQJAZl6P1ij/nHBOuanLfMJv9FT
 pQgSnBW7IjyjgeSFNpi8bJAVshzFaTY=
X-Received: by 2002:a05:7300:1141:20b0:38a:b527:8597 with SMTP id
 5a478bee46e88-38b27863d1dmr698769eec.2.1797906363960; 
 Mon, 21 Dec 2026 18:26:03 -0800 (PST)
Received: from localhost.localdomain ([2602:f656:3::4d1])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a337c55sm28916438eec.10.2026.12.21.18.26.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 18:26:03 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 Christian =?utf-8?q?K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] drm/amdkfd: protect SVM range walk in
 kfd_criu_checkpoint_svm()
Date: Tue, 22 Dec 2026 10:26:01 +0800
Message-ID: <179790636185.778303.9930371178327367180@gmail.com>
In-Reply-To: <20261212051511.208514-1-wirsbf@gmail.com>
References: <20261212051511.208514-1-wirsbf@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailman-Approved-At: Tue, 22 Dec 2026 08:35:39 +0000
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Felix, Alex, Christian,

Gentle ping on this patch. Please let me know if any changes or
further feedback are needed.

Thanks,
Li Sheng
