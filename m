Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33992606A31A
	for <amd-gfx@archiver.kernel.org>; Fri, 25 Dec 2026 09:35:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J5OQNE0Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE64710F3A5;
	Fri, 25 Dec 2026 09:34:55 +0000 (UTC)
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com
 [209.85.216.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6621F10E4F8
 for <amd-gfx@lists.freedesktop.org>; Thu, 24 Dec 2026 13:23:16 +0000 (UTC)
Received: by mail-pj1-f53.google.com with SMTP id
 98e67ed59e1d1-3bb812cb6deso1281736a91.2
 for <amd-gfx@lists.freedesktop.org>; Thu, 24 Dec 2026 05:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798118596; x=1798723396; darn=lists.freedesktop.org;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=D0X19CLRjvbAyAeQwVyks2/dHT91jB0JZtGY+/VAHCk=;
 b=J5OQNE0ZuhqPQovSdjtiQ8h9sgMLYKszZlxd/zLfUbvXJmS5DrWj6EnIgeVStus4rf
 +1z+nTCuWWWwHOHvwwMzQy85y6thzx0bPnQlH7HHWPPLA3adVLWcUcYjLawavpEGRsgZ
 jby5n8D5MynDny+TQOnFkyQHwLXsXalv+Rqe2QUgIPK7z/wLVIoTyZYmYXIj8c9lp9bA
 2sP8FJmb7Bc5nniUY2wDcpK6rM579+YOLkAOHLdnwnORqq3UHdaAn/VRJUNYJ7anAumj
 OTCKesG4RbQ5unWexBOm4WhrcVs8w2W/v/01ki1CpQP3SuWDw4Um40YKsRaCs2EoNyOU
 fOHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798118596; x=1798723396;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=D0X19CLRjvbAyAeQwVyks2/dHT91jB0JZtGY+/VAHCk=;
 b=l82TjMrhEd+LvTduXSDV5yYhshOSncaZUVIncMHwB6mvhVfYaAPq25i4EKmulYbLjO
 KKKDGP6oRBlVXSv1Lue5CBdQkx90gyQb6oc3zvHkVQibwlLhGlRgQmuYwrNLi3PZpD/n
 +B/otKOX/ECHGTR5xCIy5fDbsKE6KOetUKfxUlK9gNuVQNb9FOXDYpSprv6L0R1ZedZF
 +6CcN32SLLg+/a5UoZ1C45RVoC0GrAB11mpVknSokUSesLemcwTnRSWraMzxjMprVoyB
 LLO8EdIxnya4ZeQfh2hIFB/eGi454V/p+G+SdTu1eO/o/KwCAgAgcRWi6pxsC5xwezVW
 DyTQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEeLU0wtsaaa+/nP/9Y3rRZvVy06esOMsy6I++aK0g03n3CfjnLabPwvtQsbpcjhqQZnfmQGRCC@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFI+wcdgCoalWmeEWAhQoMou3j2ipycGgjA1+kIyWwehBPA89h0
 ASjxAJCDT1G0zvKxjWkXTbl3orekdWDu07qX1BED/asGWRxcDj3UAkSW
X-Gm-Gg: AZFdTZc55Pd5zix74kbiZ4qIsCI0aOgug+0M4WEgXKDjO0tHIJZ5T4PP3dtLfBqwBqQ
 QkSX9hpVkn4ZbH7dji2MSGtHHokJ966Ia+7so205tHd3QWh07jqe6PipSLzkbF82HcxDIrs36mv
 dJ60eGcW06YcRHSpXwUUDb3YrSfI8snYtOTRTggI9V33Etv4rtj+9CuNGAd5w3dJi4urAVkaFlp
 lz39dyyZQw2EGOhofgBZ17T1ELrQFm6E4HbdjNa1GNwEWU/wGzF8S6o2+hOYzdLIZ7lFmtUlHp/
 mp3WJ5LwK92hznxalBkexhS+H3mi+xUvmSWhqrI8YLMiTtNBPV6xRXUMYwfeVr+a6Akf4EFeYSH
 d5niJxhhgsSa/Oh76MxBJaLFf5pPRJHjFQ7zu1XDeMmWLEJqYxiCMAsXpg73EUddcgv8nGGPiJQ
 2W9GADhCsktOqhX39zD57+PCDRu5S0mHyveGaAVwAQEmmyKOnbgB3OH//fDEANSJrlta9+KGdZT
 ZWtu7mgEKd8Zpv/VQ7AtLQNRcNppu1FnqhiNt7HXljGw2gS2XEavjMTl8DmbbRfeHWgOD1RV6w2
 izwesgymHfHQhCwjdfpWEvJ+gaiskXOWibGR7hTOcuT0H0FfpWhyS75XxVc=
X-Received: by 2002:a17:90b:4a44:b0:3b8:a67d:ba5f with SMTP id
 98e67ed59e1d1-3bbbb487c63mr6882031a91.15.1798118595743; 
 Thu, 24 Dec 2026 05:23:15 -0800 (PST)
Received: from [192.168.29.85] ([2405:201:a414:19d6:26e4:d370:f06c:7003])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7c841951sm22534055a91.14.2026.12.24.05.23.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 05:23:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] drm/amd/display: fix USR retraining support check
From: mdshahid03@gmail.com
To: mdshahid03@gmail.com
Cc: austin.zheng@amd.com, jun.lei@amd.com, harry.wentland@amd.com, 
 sunpeng.li@amd.com, siqueira@igalia.com, alexander.deucher@amd.com, 
 christian.koenig@amd.com, airlied@gmail.com, simona@ffwll.ch, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <179552593350.187453.11405172136554803760.b4-reply@b4>
References: <20261101104727.141852-1-mdshahid03@gmail.com>
 <179433297650.153576.17456786292064820559.b4-reply@b4>
 <179552593350.187453.11405172136554803760.b4-reply@b4>
Date: Thu, 24 Dec 2026 18:52:58 +0530
Message-Id: <179811857824.11787.12639158291150651930.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:34:04 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

Can i get some review comment on this patch.

Thanks
Shahid.
On 2026-11-24 18:42 +0530, mdshahid03@gmail.com wrote:
> Hi,
> 
> Could you please check this patch and give feedback.When time permits.
> 
> Thanks
> Shahid.
> 
> On 2026-11-10 23:19 +0530, mdshahid03@gmail.com wrote:
> > Hi ,
> > 
> > could you please review this patch and give your feedback ,when time
> > permits.
> > 
> > Thanks
> > Shahid.
> > 
> > On 2026-11-01 16:17 +0530, mdshahid03@gmail.com wrote:
> > > From: Mohammad Shahid <mdshahid03@gmail.com>
> > > 
> > > The USR retraining support check tests the address of
> > > USRRetrainingSupport[j] instead of its Boolean value.
> > > 
> > > Since the address of the array element is non-NULL,the
> > > condition can always true, even when USR retraining is
> > > required but not supported.
> > > 
> > > This issue is reported by script test_addr.cocci.
> > > 
> > > Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
> > > ---
> > >  drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c | 2 +-
> > >  1 file changed, 1 insertion(+), 1 deletion(-)
> > > 
> > > diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c b/drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c
> > > index a8519f547dce..74cb65687a50 100644
> > > --- a/drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c
> > > +++ b/drivers/gpu/drm/amd/display/dc/dml2_0/display_mode_util.c
> > > @@ -412,7 +412,7 @@ void dml_print_mode_support(struct display_mode_lib_st *mode_lib, dml_uint_t j)
> > >  	dml_print("DML: MODE SUPPORT:     Host VM or Immediate Flip Supported        : %s\n", ((mode_lib->ms.cache_display_cfg.plane.HostVMEnable == false && !mode_lib->scratch.dml_core_mode_support_locals.ImmediateFlipRequiredFinal) || mode_lib->ms.support.ImmediateFlipSupportedForState[j]) ? "Supported" : "NOT Supported");
> > >  	dml_print("DML: MODE SUPPORT:     dram clock change support                  : %s\n", mode_lib->scratch.dml_core_mode_support_locals.dram_clock_change_support == true ? "Supported" : "NOT Supported");
> > >  	dml_print("DML: MODE SUPPORT:     f_clock change support                     : %s\n", mode_lib->scratch.dml_core_mode_support_locals.f_clock_change_support == true ? "Supported" : "NOT Supported");
> > > -	dml_print("DML: MODE SUPPORT:     USR Retraining Support                     : %s\n", (!mode_lib->ms.policy.USRRetrainingRequiredFinal || &mode_lib->ms.support.USRRetrainingSupport[j]) ? "Supported" : "NOT Supported");
> > > +	dml_print("DML: MODE SUPPORT:     USR Retraining Support                     : %s\n", (!mode_lib->ms.policy.USRRetrainingRequiredFinal || mode_lib->ms.support.USRRetrainingSupport[j]) ? "Supported" : "NOT Supported");
> > >  	dml_print("DML: MODE SUPPORT: ===============================================\n");
> > >  }
> > >  
> > > -- 
> > > 2.43.0
> > > 
> > > 
> > > 
> > 
> > 
> > 
> > 
> 
> 
> 
> 


