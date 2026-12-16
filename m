Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D462606A326
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 15:08:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcqQdnl3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD7BF10E96A;
	Wed, 16 Dec 2026 15:08:38 +0000 (UTC)
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com
 [209.85.128.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1CA2910E96A
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 15:08:32 +0000 (UTC)
Received: by mail-wm1-f41.google.com with SMTP id
 5b1f17b1804b1-4bb64ef5a00so14983045e9.3
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 07:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797433710; x=1798038510; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=+KeIt/pgMg5bdt9EcwmXYt3FUh5PsiYAuj80c1jyk0Q=;
 b=FcqQdnl3nkf6K2GDWvK37T3UTyfk8Vlac7fqYFikBt67n04A6BnAiFBl4OUne4UHUz
 ceyvs5oLgKZ/PGTx0L/qEbd3WMT5+TYxp2LTYj05UDb8Assu8jCp7DOE1zMhRDqKM2QE
 sIaGR9kxQBjEXCD5ohGCW3byEUqzzGz/RTY1QOpUvkuRj1QT82uFf0u9bTu6KeHAVOY2
 uUEq1uDacBQy3iS4LJI5y+5gRxrIBT7tINJ2IBSl51L1kYivWwMPQZD4X2is8MYVS3uP
 Ex7ssqy13bnEB49kCZ7Its7VitUZoZHGRuKCDEzmYDGvUkykUr98bp9HLrhH7g02Nboa
 4LGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797433710; x=1798038510;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=+KeIt/pgMg5bdt9EcwmXYt3FUh5PsiYAuj80c1jyk0Q=;
 b=i8yP2tklbLxU8I0dNEn28zuOkCR8Lj9rWDPIZtyJJWUV4N7OI9mxKazX9DlU7xX0b9
 ZnIUpc/eKIXrHhmJXKZ4gR7mLFrHSProdRJMdI8UK0MXRM4TCw0R6k9sRIvlFa8j7bBN
 QUCys5yqVxnOXIX+PVtyFCE9u489m6TQq9A1aQohTujC/tUIjOUt9/IqSQSawaEqPW4u
 8Vu99Ic458ofCUXqxvq/S/ODqUAfJRY+g1NQZvLamWVvYSaIi8+GqJ6mouFA190md6xn
 PbpUu59J2hgEFE0+MAPbgPeJW8FQL9UtM+oSat5FWRhOtsAgKqvFSC9odHsPx47iyxCQ
 PwhQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEVDxL0rTjYpSbcZBD07F9Wifq4XZk1l0wqEdUaoLL9kKGTgTi0pZYmuyoXOI/JNwuI9v7bCO8G@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFRqbkm5PrjvkA/y07+lVaKxekbp/n95joh7bjLp4L2lpoRwVNT
 TNFneXKnFMOFJgekuEzVf4KqApkOtpoPowhEmvD0l/wd/XRLTA/miaGc
X-Gm-Gg: AZFdTZdkGlQfPxYmV+RL2BjDaHrarF4xZ15xULztu1Cw7hcz9gW3e4xVh1ZLvaEZztP
 /fAl3DV/i/VTvKiPV7m9tWmeoyZKYEq1KsyeRuRxAIhvzMf7KZLCqUy6rm4dJYuDdHpm2jeMyBh
 rcZxByQG8Fl6l4o0vk+FxKWZCspT3/b7NZeuCPmqSeMy3spTOSQmMhq62b43HCE1yfte3wSgVAY
 6GMAlvwy11oLc7DT1iG63qjRfvIZH9fiYsfunJ7FgAngvOVxYrmXlf6/9CSzPNykzJzuEUQWLJt
 VJqrfARLQ3Cr5q3l/ENa8NFxMR3b479SSjMgti5OI7pR6y7zcYnGXJNk/hdA8djOwQGlSsZeCZ2
 VcNsgav1q8dMEp3ipJzeMFXUNeX37u3CYP9GgWFkuaIusHYm6m7KlqCEVmB5FEJGEc6BeNaMPaG
 U6J4Cceq64SR7mqpRPi36Rur25tDzyZw+Npu3J/fYUJ6X+NQysEyjZCgVR2977jsWZSJ92NQSIQ
 82Hx8DEnRFy81yKFTooda8wz8UNr64xV+B/4/y22y5JLzVGFhLJr+cKVrT+SzyZ6m3jjo6GDTl8
 B9IDSPuIXL3oWquWPYEvHfTUU4nD3FBuaSxAK/tlV6WUMf2e81GP5pF5BAhIs0qByZtXDRvPXsJ
 BaqgXNRwkrHMt0dIDCUCVD4RXYhE=
X-Received: by 2002:a05:600c:8b05:b0:4bc:1dce:fa57 with SMTP id
 5b1f17b1804b1-4bd936c1c87mr56149445e9.35.1797433710285; 
 Wed, 16 Dec 2026 07:08:30 -0800 (PST)
Received: from [192.168.2.123] (95C81074.dsl.pool.telekom.hu. [149.200.16.116])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd8bd7dbb6sm131370115e9.1.2026.12.16.07.08.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 07:08:29 -0800 (PST)
Message-ID: <cb91a680-3e3e-4200-8985-ccf99cb02434@gmail.com>
Date: Wed, 16 Dec 2026 16:08:28 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/display: Disable unsupported signal scrambling on
 old DCE versions (v3)
To: =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>
References: <20261216122332.860712-1-zboszor@gmail.com>
 <695074eb3ffebdb1634451041e15ccd1719e16dc.camel@gmail.com>
Content-Language: en-US
From: =?UTF-8?B?QsO2c3rDtnJtw6lueWkgWm9sdMOhbg==?= <zboszor@gmail.com>
In-Reply-To: <695074eb3ffebdb1634451041e15ccd1719e16dc.camel@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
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
X-Spam-Status: No, score=-14.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026. 12. 16. 13:29 keltezéssel, Timur Kristóf írta:
> On Wed, 2026-12-16 at 13:23 +0100, Zoltán Böszörményi wrote:
>> When connected to a TV with this capability:
>>
>>    Vendor-Specific Data Block (HDMI Forum), OUI C4-5D-D8:
>>      ...
>>      Supports scrambling for <= 340 Mcsc
>>      ...
>>
>> DC only took the TV's capabilities for programming
>> LTE_340MCSC_SCRAMBLE = 1.
>>
>> However, with an AMD Kabini based miniPC from ~2013 (Zotac ZBOX
>> NANO AQ01), such TV cannot show a stable picture, even when
>> using a low-ish resolution.
>>
>> In my case, a 2026 model Samsung UE43M74H pulled the HPD signal
>> low after ~7.5 seconds, then pulled it up after ~1.3 seconds,
>> resulting in the AMDGPU driver to tear down and re-program the
>> HDMI signal, which in turn resulted in constant loss of signal,
>> with the TV finally announcing "no signal".
>>
>> On the other hand, with kernel 7.3.x and using amdgpu.dc=0,
>> the picture was stable at the TV's highest resolution, in this
>> case, 4096x2160.
>>
>> The same TV in another mode (depending on its "Input Signal Plus"
>> setting being on or off) does not announce the vendor-specific
>> data block, and the highest resolution in this case is 3840x2160.
>> Both DC and and amdgpu.dc=0 generated stable picture when this
>> "Input Signal Plus" setting was off.
>>
>> As pointed out by Timur Kristóf, a TODO comment in
>> dce_stream_encoder.c
>> says that LTE_340MCSC_SCRAMBLE is a new feature for DCE 11+ but
>> it was programmed unconditionally for every DCE generation.
>> On the other hand, dc=0 never programmed it.
>>
>> Change LTE_340MCSC_SCRAMBLE programming to do it only for
>> DCE 11.0 or newer.
>>
>> v1: Narrowed down testing on DCE 8.3.
>> v2: Cover DCE 6/8/10.
>> v3: Use the Fixes: commit suggested by sashiko
>>
>> Signed-off-by: Zoltán Böszörményi <zboszor@gmail.com>
>> Assisted-by: LLM
>> Fixes: 4a36fcbaec4e ("drm/amd/display: correct stream
>> LTE_340MCSC_SCRAMBLE value")
>> Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6018
> Thanks for your patience hunting down this bug. Nice work!
>
> Reviewed-by: Timur Kristóf <timur.kristof@gmail.com>

Should I re-send a v4 with your RB added?

>
>> ---
>>   drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c | 3 ++-
>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git
>> a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
>> b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
>> index 362a3c6ce7e3..2d4c2c0c98ba 100644
>> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
>> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
>> @@ -1617,7 +1617,8 @@ create_stream_for_sink(struct drm_connector
>> *connector,
>>   	stream->dm_stream_context = aconnector;
>>   
>>   	stream->timing.flags.LTE_340MCSC_SCRAMBLE =
>> -		connector-
>>> display_info.hdmi.scdc.scrambling.low_rates;
>> +		connector-
>>> display_info.hdmi.scdc.scrambling.low_rates &&
>> +		sink->ctx->dce_version >= DCE_VERSION_11_0;
>>   
>>   	list_for_each_entry(connector_mode, &connector->modes, head)
>> {
>>   		/* Search for preferred mode */

