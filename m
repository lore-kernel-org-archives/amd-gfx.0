Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330BB606A320
	for <amd-gfx@archiver.kernel.org>; Mon, 30 Nov 2026 13:44:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbUPwcQt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C83CA10E539;
	Mon, 30 Nov 2026 13:44:16 +0000 (UTC)
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D773410E1BD
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 08:51:13 +0000 (UTC)
Received: by mail-dl1-f44.google.com with SMTP id
 a92af1059eb24-1b5786e099cso9706109c88.0
 for <amd-gfx@lists.freedesktop.org>; Mon, 30 Nov 2026 00:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796028673; x=1796633473; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
 b=BbUPwcQtLTsOMcXulzb7KCqHBF3R2Lx8Fup2PO1mS0EjoSYshrxRuPqHcy0Vp7vceg
 esG8ba3cPa5Cgt1Ld2lcw2eG9rijYFbxsngjDOw/ue+54nPpReFTM3WkpyadBqYwcyYg
 mNUNFcyODZIaO6QAIdHFFWdyIs1gWFtca0wcTyM2ozMNWU7FXD60xZ9H1+8l91R1RYCE
 EaAD/8uPJAl0VAMP7yLprqvb8lpu+yk13d504jreaDV+6T7YvAsIh9Pl3OqbYZbN0P67
 CfxO//nvA7m5gFUKqlsOmx+gsz0ZXiIsi160KmQ5q8V6txQ2UO4/LEZVa6JazTb92tow
 wFYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796028673; x=1796633473;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=L2MXZRGSXMcxPplx57iuzh2XgbKwMLoVpRSaWcT/AbQ=;
 b=TK1CM1zV6D8//v9avEmR7UHKwWGz+o9X1zIehCUQwZM4i1FeCeFUJ1NGsn9hId+mZm
 S6WD3ynIaWkbpFWuu034AlyqUP56GY0fmYsyL9xE0Sk5u4oVGGvzlrZUjNSQcKCvahCz
 CPiSl7hONZemF9E0cn5zBew4L+YTQSF+PQ+bsGIzFR7D3ODsdrT4erVyvyUow7rNy6Xt
 Wjbw/iNCmmMRtbAy5kGmFigeYuzxKbGFJE6feb5IW5yYJFK65Wn0RS4QVhjcA5oU5dTg
 Kx5yAQgs87YSY0Wemjr26HrBV+kW4xIZq+I6hwBelnzjSheMYFpvqWFDpCQEC4EbiMaS
 qPSQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEpmh7j/orQYYzBrAXJtlZaJLBlFRqP3UM3ZsCRgHIyRYMet2gdGZ1FauGG8HfUEDrtrs95+wnD@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9q/5ZhMDacQVSmWclzEypkZkc9SKQeY1W6IWfTB4eBUelumn9y
 e9UtrYTNE+Y4C1AXc+qUyWfl8hXXNAdQQNWH4rRPweDzp5IInFBYJeQ=
X-Gm-Gg: AZFdTZeXNkwxaFmtY9bGQIcH3dJYzTF/ynE1jy4hmbNKAyCtMwYw4CtznirtBK1xkLR
 sEk5uS6DCKAdYA5DSu9ZGohB8SA4EkeQZNspukGQhghCdwGNSHrgnjllimCKVLceN7Et4UEr9t2
 d1HJwh7aI5r91/v56aYPSGkj5p6hq5TCvSZnM6atqkP8wpuRYyPBGX7IfbG7nnuH1WmchFoWdnw
 TnOzM1EK0OnruBK1YLf9LpNmNEvqvHhLZ6jJNEaeshsrwuAlzAkEydLBysKmpEh4yvc+AS4XxNT
 qLb89e8mHwbaSOFfGeduczkfbHHI3Ek4xGJZdUiLb0OH4VIjqFqA1HjqI01CmaHfPXio53PAJFz
 47KhBLq0tMqQ5RGkOOXsBEjGOzMU2ypl3CuFC6vPVDn7fY65/eZ+b3hfdwMbw7TJaQMO0UK4CaG
 NmfWowJuYlcvB/8QHYBwyxy0GUHsZWQjI66IWadYqHgnfmN1PozaOPXfKjH8dyYPgtubZWy1T61
 vU+kZMdFq6oxIcqvhKAtVib4f4J9pMWMhNm8XjTCbnC4IlLIr5JMxsDDNjUoXX+4HGF4EiYIFBD
 JsEiTGp0FUyDZNZoiQkB6qV1KYk0miw4W+xI491qhzW0cx8SO9dpDmTOZLFroqVIDylf7926k3a
 zu1hWOs1NsQ==
X-Received: by 2002:a05:7300:c00e:20b0:386:c3ab:ab7d with SMTP id
 5a478bee46e88-386c3abaf3dmr4503551eec.3.1796028672778; 
 Mon, 30 Nov 2026 00:51:12 -0800 (PST)
Received: from at-Standard-PC-Q35-ICH9-2009 ([106.221.64.11])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566cd46c5sm122418163eec.11.2026.11.30.00.51.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 00:51:12 -0800 (PST)
From: Atharva Tiwari <atharvatiwarilinuxdev@gmail.com>
To: atharvatiwarilinuxdev@gmail.com
Cc: airlied@gmail.com, alexander.deucher@amd.com,
 amd-gfx@lists.freedesktop.org, christian.koenig@amd.com, dev@deq.rocks,
 diainquiries@protonmail.com, dri-devel@lists.freedesktop.org,
 ed@aicharmers.com, harry.wentland@amd.com, linux-kernel@vger.kernel.org,
 simona@ffwll.ch, siqueira@igalia.com, sunpeng.li@amd.com
Subject: Re: [PATCH v3] drm/amd/amdgpu: Add 5K Support for iMac20, 1 and iMac20,
 2
Date: Mon, 30 Nov 2026 03:51:02 -0500
Message-ID: <20261130085102.1205-1-atharvatiwarilinuxdev@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261123102740.1389-1-atharvatiwarilinuxdev@gmail.com>
References: <20261123102740.1389-1-atharvatiwarilinuxdev@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 13:44:16 +0000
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
X-Spam-Status: No, score=-3.5 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Can I get an update on this, please?

Thanks,
Atharva
