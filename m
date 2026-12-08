Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8E60606A32D
	for <amd-gfx@archiver.kernel.org>; Tue,  8 Dec 2026 13:54:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JTHXxPoy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 29DF410F960;
	Tue,  8 Dec 2026 13:54:03 +0000 (UTC)
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com
 [209.85.210.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FBBB10EB11
 for <amd-gfx@lists.freedesktop.org>; Tue,  8 Dec 2026 01:11:53 +0000 (UTC)
Received: by mail-pf1-f178.google.com with SMTP id
 d2e1a72fcca58-8b4c8b51b58so2561971b3a.1
 for <amd-gfx@lists.freedesktop.org>; Mon, 07 Dec 2026 17:11:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796692313; x=1797297113; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dck/rl9X1d4/IuejtGTXi2UqoALWYCyNq99GadWIt0Y=;
 b=JTHXxPoyXFmwDA0DInHqSUPcGxPl8UP/pkTAxFl8eYc/7hm/YooJq8lr6d/Cbpja2f
 NNGsgU7hOlkAU5tEnVBIotrhbDbAiMNM21ZjUqGWhHMtNCpQswjkTVwxv1Qh2H7FrRDM
 vMuqf+DNjfNQldj0SbGIO5EUiH6CEC9KHUOYvWpJx5H0jIp3hQPrAE3ql9ZXkrAkRTXY
 ciWCW9lPYuvx8Aa1cXIwxnPsOP2Vns8O3p/XmYqIzx4J6RG1wlNKabcok80PazAi3Sux
 8HT9Z0AgLH1RXQ63sIdREFMCpSbWUf3YSSUIFahebocq5XLO3R6NUl3ca3f9UsC3ytSU
 xhsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796692313; x=1797297113;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=dck/rl9X1d4/IuejtGTXi2UqoALWYCyNq99GadWIt0Y=;
 b=e6K6nOcnA10gq/gVNUfgcfHLTZaTHCforN+diSJHsVYWGBCwXNbfGabB7rPWF8pLqg
 2qE6Zc2r3ZRMHQihRi7JmyGtnUVgYhbaY/SofP0ExGFMu7cyrBLt4G1yjtPfCvZ94gnf
 fq6GyWU2GX9oXKebf2zTFopGH/zNTfey88O9KzUgVNeNN1Wltah1rNX+I3eiLmasWKPD
 aBayPqUvf4moW8SxxBiyJRHHrCQBxgSupwlWMRJiDPiqPL8olYPcg1Tow3NjFFZzIalH
 efAxMYm6IXaAAjUwJq3dRPdYfcnWliUTyLbG9/95sIKMVBNQO0GXWqLALcmRyVrIW+Tt
 aJ/Q==
X-Gm-Message-State: APuU4Z9BqFDFHC/ZVekSSMWDkg/AUxyxiNBGbbtpWFlsA5oB/jJYUCkR
 I+X+0GZ98BL5sXxNhqw9gcQmO4RShK+S7o3MkNHjaIMG+lVaQpoM+g1Q
X-Gm-Gg: AZFdTZdmT7FWozNLvRpQ85k86TdqaRSx7hycqGMCoqIwYr+ZXeT7LyUdgKC2i0r9ioJ
 GLFnoyujgCVtUvMkbNsaqSGVeqbRKNOdWCO3bTo8RnIoNC2+51wHBObprnAEJpV+qC4hgavuaxJ
 fg0JlX8BuD0RnYr07L0oCQKgZOnuK2C/mmCefM5DGZ+JRnkUTO56N5i8gOWTNHyvVj2LyCfOYih
 JIxr5bWHtd4reHuicl6syF2oks6ErQ4ARaQLt2lxG9zb6lp5wywBe+FWiH/UEobQ18+N2pB7/My
 yG8medOYMUa9evc4C9iQiy2YY+ji7j5sQf9t2j0PFgE4HyOJbM3NEa5GU6H7fi25ALqqoXQDG8p
 jKhO/2bMgT87lSo+CthM7CDWrgDk7XmDvXaHfnoh5OQ8hagBF/QBD3a0tcAFf5/Ja67XkB3yj8n
 b/MyEi+JXKRWMATseW8CTXKVY0SlQs+ohYtXeuud4CoaevOFwFLg2kaLDhA5vg9Oqaj3deecuyG
 cnluHgX1szxOo8jNSI+pvf8ieLBxnMgghefunCD5py0AjiCjNw2HRgcGzlQOFyGV9XhQOQdO/t0
 qPjyQw7Pd16uYMmqbL6Cr28J13PaRxjsO7ShOnH91idfla5846Je2KIx3/E+ym7+OSoXJBcEMB0
 tEIe7x+I=
X-Received: by 2002:a05:6a00:a20e:b0:8a0:6a3a:f853 with SMTP id
 d2e1a72fcca58-8de2eda9fa0mr11981861b3a.58.1796692312589; 
 Mon, 07 Dec 2026 17:11:52 -0800 (PST)
Received: from evo ([115.164.119.241]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8de13391da3sm6804083b3a.43.2026.12.07.17.11.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 17:11:52 -0800 (PST)
From: Ambareesh Balaji <ambareeshbalaji@gmail.com>
To: Wayne Lin <Wayne.Lin@amd.com>
Cc: amd-gfx@lists.freedesktop.org, harry.wentland@amd.com, sunpeng.li@amd.com,
 siqueira@igalia.com, alexander.deucher@amd.com
Subject: Re: [PATCH] drm/amd/display: Restart DP stream if the sink doesn't
 lock onto it
Date: Tue,  8 Dec 2026 01:11:40 +0000
Message-ID: <20261208011140.2699585-1-ambareeshbalaji@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261112035103.3937543-1-Wayne.Lin@amd.com>
References: <20261112035103.3937543-1-Wayne.Lin@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 13:54:02 +0000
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Wayne,

Thanks for the clarification on 00205h, I'll fix the commit message
wording. Apologies for the late reply, was busy with other stuff.

No IRQ_HPD occurred. I traced handle_hpd_rx_irq and
dc_link_handle_hpd_rx_irq across several replugs and only the long HPD
fired. The sink never pulses HPD while it's black, so the source only
learns this by reading SINK_STATUS.

A quirk is fine with me. I'll respin it so it only applies to these
glasses, matched by EDID vendor/product.

I haven't tested shorter timeouts. The glasses' USB side enumerates about
1.5 s after HPD, and the stream locked about 0.4 s after the restart at
roughly T+1.3 s. I can test shorter values and report back if that helps
decide the quirk's timing.

Thanks,
Ambareesh
