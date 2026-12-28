Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C01F606A697
	for <amd-gfx@archiver.kernel.org>; Mon, 28 Dec 2026 11:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vtTd2B9Q
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1414E10EDD0;
	Mon, 28 Dec 2026 11:11:10 +0000 (UTC)
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com
 [74.125.82.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5D1710EDD0
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 11:11:03 +0000 (UTC)
Received: by mail-dy1-f171.google.com with SMTP id
 5a478bee46e88-386bd881d39so8094983eec.1
 for <amd-gfx@lists.freedesktop.org>; Mon, 28 Dec 2026 03:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798456263; x=1799061063; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:date:message-id
 :references:in-reply-to:subject:from:to:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=xZYAglBsvB87QAjqOqaojK2lsAYErBp2EMHwxH33NiA=;
 b=vtTd2B9QNusieELKTYe0gtf2X32Ha29THUn6CT+d83xq8DmS2heXEQ73+xZ9kUnIp5
 fz5thfMZEUNgARh2qopAofjfFDQ/0VliiODJQtXvuaH07BrCZx6oMa8LPVeq54Qkuvxv
 IGO9ZPJIs9m7p8iloGy2a5h87BeBbCEkx++9d7q8PDQnVSC/+bIC6omXuE/eQGxRPj6Z
 cWtEUbio6JMxSLWM+CkUJ5ZDB2887P+//d9HjDU95ChSYOYHXk02xhxAsdrieSyOIPtr
 kVl9XP6keaV68FUX8eU7Fg3K73DQe5VSR2RPbKwC971FzPRlBmHnNqZKmRqgJF3U9Cf6
 stZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798456263; x=1799061063;
 h=mime-version:content-transfer-encoding:content-type:date:message-id
 :references:in-reply-to:subject:from:to:x-gm-gg:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=xZYAglBsvB87QAjqOqaojK2lsAYErBp2EMHwxH33NiA=;
 b=zP4/yizK7GYCMwTGHFUvqZqhoRUXjbakuoIN5fCmf0QvVwxAA4roGguJWqGPJt9d/V
 pzXIKfiAlNx/ZWBIMM3f82A32WwdsThgcxV2o+02e66HJNHp/qhk8AuSP+x+QUBiJ8aG
 BgAGsGQuZqkrJBiYlFU6ofWFHKnwOehhGMJ72/AGXV85ov+2HS7m/2EADDn71HpFIQPv
 UmbeeL1OHfOmxamEC8sW8DFag62DYABdyn1gR0wtyKmAkiVR9FtdNNcLkweXGCieFICn
 LuE2ASXbDN6N8vVz88fy17XOe5QVnMg22jQh9RIy5dq93q6p4rFZ++Ifs8QTrcLFxvN0
 hjrQ==
X-Gm-Message-State: AB4q+uH0AFd8q6ggc3QDLVT6LB1kqWNx41lPHNSx/pBHO+533N5o2lJt
 rZLal4qZvmoxls/vrM8nlLR3BPn2+M5ANns2Lz+m9nla3LMXWxzAOMUVdlrxQQ==
X-Gm-Gg: AZFdTZeVgiiVTfgBX2jBKI1k6X4SDLJWHyRD0aL7AyTjCxf/BaMu0+Yhs6HyVEsAJWv
 4l2FPWClKykvQkXB+OzT9InZ+eFiO2y8ZFQNNVb/jsRdVyd5SHiixIYE+Ay1E72YMq5M+b6NzFH
 e1GnhGEr3DT1aug5E22jjPj7KX8SqOW9vhXHtlHtddE0XgXZn4POBZ71mJq41Gpp6Q6ozIn2pxP
 uu/jreCu2jhannaJnDErPaG8m4XhSO1BwIhNlnAI+wV+2EVO8DEhUxLDj1Sien+nc5d04bUePfe
 RwGIKJfIrV42pKNvHIEnmxdt4rn5nZ4PGoM2xDqzSt5GFgSduhh3KTlOCyemVxze0Wr/l/gA3N6
 hCuqkpHgXX5tWsAl53KIN+asebT9itKl5hQTF2HdSA1+MDcXKMPLrhFIpBpVqe/4/D3M7M5xZxV
 lsIj250P1wF0WmY82YlZEPiSgiIIeoFZPAgxS89hOkARu3IbKvNTW/SVBQe2MK9MKpK98ahZVvV
 C3MqiSC8OggCTytX4HPLgmvoPvLH3EHVtY+CHGSjEvKBqSHM0BEvEGhLfAR3esfjwwyjJR2Vg2N
 sFbb1wStcj0VfSC4c98PaB1+gaRcpbTGK5z9RIb+HyWQgHkhI3mxOY/8P3TYT8l1TUQWAW/ZfgJ
 ItVbEjpP3gcRssA==
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id
 5a478bee46e88-38b2785a3c2mr30335744eec.7.1798456262799; 
 Mon, 28 Dec 2026 03:11:02 -0800 (PST)
Received: from [127.0.1.1] (102-182-1-138.ip.ahisp.co.za. [102.182.1.138])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d372e570esm28930150eec.21.2026.12.28.03.11.00
 for <amd-gfx@lists.freedesktop.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 03:11:02 -0800 (PST)
To: amd-gfx@lists.freedesktop.org
From: Confuzedstuff <iiconfuzedstuff@gmail.com>
Subject: Re: [PATCH v4] drm/amdgpu: escalate if shader stays busy after a
 compute pipe reset
In-Reply-To: <20261228-fix3-staging-v4-1-ae207a570009@proton.me>
References: <20261228-fix3-staging-v4-1-ae207a570009@proton.me>
Message-ID: <179845624951.233190.15748263176274343785@iiconfuzedstuff>
Date: Mon, 28 Dec 2026 13:10:49 +0200
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-7.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Applied v4 to the CachyOS 7.4.0-5 source (built locally as 7.4.0-7; one hunk =
re-anchored
to our base, the check logic unchanged) on two RX 9070 XT (gfx1201), MES 0x97=
. Ran
tools/hang_ab.py --case 9279 --evict copyonly on the headless card: it hung, =
and the
escalation fired as described =E2=80=94

  MES(0) failed to respond to msg=3DREMOVE_QUEUE ... status=3D0x81000301_0
  MES(0) failed to respond to msg=3DSUSPEND ... status=3D0x81000602_0
  failed to suspend all gangs
  failed to wait on hqd deactivate
  shader still busy after compute pipe reset, GRBM_STATUS 0xa840782c
  MES might be in unrecoverable state, issue a GPU reset
  GPU reset begin!. Source: 3  ->  MODE1 reset
  GPU reset succeeded, trying to resume
  GPU reset(1) succeeded!

The card recovered by itself, no reboot; a fresh compute context runs a matmu=
l cleanly
afterward. Second board (RX 9070 XT) and second kernel (7.4.0) confirming v4,=
 alongside
your R9700 + 7.3.11.

Disclosure: AI-assisted; the logs are from our own runs.

Tested-by: Confuzedstuff <iiconfuzedstuff@gmail.com>
