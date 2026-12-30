Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2971606A31F
	for <amd-gfx@archiver.kernel.org>; Wed, 30 Dec 2026 07:59:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N8EI/y61
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 850BB10E290;
	Wed, 30 Dec 2026 07:59:38 +0000 (UTC)
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com
 [209.85.128.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 708B510E2AA
 for <amd-gfx@lists.freedesktop.org>; Wed, 30 Dec 2026 07:59:32 +0000 (UTC)
Received: by mail-wm1-f52.google.com with SMTP id
 5b1f17b1804b1-4bdc46187d0so46753685e9.3
 for <amd-gfx@lists.freedesktop.org>; Tue, 29 Dec 2026 23:59:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798617571; x=1799222371; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=cKRaRH2E0BcRxYmVtuUtoduS+hqgc2+spHWQM9GhVj8=;
 b=N8EI/y61awY7RahS3V8gjGIdOAfpmMZg/JBM66ntPP0AmzJB+uvOAuiXEYUF/4NDR0
 wQ43vga4cdt4Svwbm7tzZjTAhjgG5SlZfSrSp8wukQ1YOrDCfqhG7aB45HkRpbiHXxDY
 U4MDUTw4ry5b9AT1xcWIJThe1e65qDifm8JbrhoxkMbnx32I1y5qdlv2yg9qtwO2+MI/
 t40+1/ntcXgNtPuUr43cnFIpXrp80pKZhe4utBcf3c7q4JlT1qUNiBMPbyJ8TyUyE1Wk
 aOKISe8iIq6PQDo8dP41lKw/Suh0fMrFgN2+sSV3PqC6+aOa8czPbdaD5jUqkjRT1H0A
 Fiww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798617571; x=1799222371;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=cKRaRH2E0BcRxYmVtuUtoduS+hqgc2+spHWQM9GhVj8=;
 b=nNkPsTZiQNoOx7w+u+UZKvx++gL8p6rCWhji4RSN3ljjpa4bvW37BnOgecss81fXCl
 ykIbOrrzpnLd7DVHIidDbCSAdh+n/u99HL7DUDUU9/bSVyrcspZX5/EDsD5TxuWia4uO
 RSuLcGxjuxymegh/3P/XftmXLdI05l1pRsQNb0wWYGCv3f6xrUL2aMSV6oGlAmKmR9kq
 aQL1nDM5o0ozZCtgqJvnILostkz0CZZVIPMq6SJ+N+d6krzEsQ8fXgF05rSosc9apiTb
 4ZvwYK2krQ2UJ4olvBRPhqXSU64rTJie9u3Fsr/DcfYPqjnxbTrP73X3KWRKD/E098Zi
 nAvA==
X-Forwarded-Encrypted: i=1;
 AL+hErH9egGAAXFNym8yFx2TtkkvZNOicqO9kZaISo0unVP7BPv92VVeeUyQGgHq5UKviPeDq4iCxBV3@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHl2mIPiYXE59QFpTpPL+6aAImOwfxBir/umYaR3AmFVETqpNYz
 Wj5xJKELS70CMVWjaOhJIevNvoC6GrlogTnlTY1gDBR+wVTyUrZEdtkX
X-Gm-Gg: AZFdTZe/J9mANqhkZMtleaovevYzIKWdOy8QSoR2vFBAznHcynFFXBs94cIKFxpVJHb
 ehr6Gp0TkMJbLCVZFeN4VAomsAi95Mv4VCrG0hrMCm0WHoSffBRqx5kgE66WwxAw26Hnjp7QotH
 laxuEr+STjN9OE4T6RWEVl35idhSzE1lmX/1RubdVkFJXt1S80dmHzu4wsSFA6hYKkQLakd7zln
 N6gfvn/7pe0b94bsV9TuXiWlBiUed0eqPJHMVZonhDghxDwx7fFNS1yhMrBuj07apl/bqNR+/+n
 zM/JT65+XhcmOH2CDHMEC7LEA7tqaWMVXzIGlGpsQOPe8oxAz7MLrlL7EZrDKm+cslnE1pfoZJ8
 gGqcb9Svssf4fjCYG0rAWezzCqPXDyXQeL//YGay1V5RgLY4RX2Dn7r5G4D8/4RKRodeWHkyWgb
 j5CKjzi9jwnkUzDOJvrGbsAvqRpTvYsK8vct0f/u98ttZFxQSzHEgSYgDcf1+0PACyUydSC6rYw
 pLx+3v9B0fIUtEkhOGVZMVlPc9mEvMeoVVbGKpaJI5u9mL6HMyrvBhaIHpju9j5yTBMYhcFAcB3
 7JWBvVRBj9FvB3PYwpd44c1va5CJuZ2/aEc+ygyZl1E9tL4BBL++GUMGSTNeZ1g7me+YauOro2J
 X1ClGYg==
X-Received: by 2002:a05:600d:81af:b0:4bc:1a45:73ed with SMTP id
 5b1f17b1804b1-4bdcf8c0e83mr371185165e9.35.1798617570560; 
 Tue, 29 Dec 2026 23:59:30 -0800 (PST)
Received: from [192.168.2.123] (95C81FD4.dsl.pool.telekom.hu. [149.200.31.212])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda363559csm538874445e9.0.2026.12.29.23.59.29
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 29 Dec 2026 23:59:29 -0800 (PST)
Message-ID: <5a82204f-4eca-4fa8-b07e-843f271291ca@gmail.com>
Date: Wed, 30 Dec 2026 08:59:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/amd/display: Disable unsupported signal scrambling on
 old DCE versions (v3)
To: Mario Limonciello <mario.limonciello@amd.com>,
 =?UTF-8?Q?Timur_Krist=C3=B3f?= <timur.kristof@gmail.com>,
 amd-gfx@lists.freedesktop.org
Cc: Alex Deucher <alexander.deucher@amd.com>,
 Harry Wentland <harry.wentland@amd.com>, Dan Wheeler
 <daniel.wheeler@amd.com>, Alex Hung <alex.hung@amd.com>
References: <20261216122332.860712-1-zboszor@gmail.com>
 <8260f76355d28066157a89f8ab4a1709837545fc.camel@gmail.com>
 <b389fa67-4c77-4262-8f28-b63e0b6a7db0@amd.com>
Content-Language: en-US
From: =?UTF-8?B?QsO2c3rDtnJtw6lueWkgWm9sdMOhbg==?= <zboszor@gmail.com>
In-Reply-To: <b389fa67-4c77-4262-8f28-b63e0b6a7db0@amd.com>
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026. 12. 30. 2:07 keltezéssel, Mario Limonciello írta:
>
>
> On 12/29/26 19:03, Timur Kristóf wrote:
>> Adding some people from AMD's display team on CC.
>>
>> Could you guys please pick up the patch below?
>>
>> This is an important fix for DCE6, DCE8 and DCE10 that makes those GPUs
>> work with some TVs. Would be nice if it could be backported to stable
>> kernels as well.
>>
>> Thanks & best regards,
>> Timur
>
> I'll get it picked up, thanks.

Thank you very much!

>
>>
>> On Wed, 2026-12-16 at 13:23 +0100, Zoltán Böszörményi wrote:
>>> When connected to a TV with this capability:
>>>
>>>    Vendor-Specific Data Block (HDMI Forum), OUI C4-5D-D8:
>>>      ...
>>>      Supports scrambling for <= 340 Mcsc
>>>      ...
>>>
>>> DC only took the TV's capabilities for programming
>>> LTE_340MCSC_SCRAMBLE = 1.
>>>
>>> However, with an AMD Kabini based miniPC from ~2013 (Zotac ZBOX
>>> NANO AQ01), such TV cannot show a stable picture, even when
>>> using a low-ish resolution.
>>>
>>> In my case, a 2026 model Samsung UE43M74H pulled the HPD signal
>>> low after ~7.5 seconds, then pulled it up after ~1.3 seconds,
>>> resulting in the AMDGPU driver to tear down and re-program the
>>> HDMI signal, which in turn resulted in constant loss of signal,
>>> with the TV finally announcing "no signal".
>>>
>>> On the other hand, with kernel 7.3.x and using amdgpu.dc=0,
>>> the picture was stable at the TV's highest resolution, in this
>>> case, 4096x2160.
>>>
>>> The same TV in another mode (depending on its "Input Signal Plus"
>>> setting being on or off) does not announce the vendor-specific
>>> data block, and the highest resolution in this case is 3840x2160.
>>> Both DC and and amdgpu.dc=0 generated stable picture when this
>>> "Input Signal Plus" setting was off.
>>>
>>> As pointed out by Timur Kristóf, a TODO comment in
>>> dce_stream_encoder.c
>>> says that LTE_340MCSC_SCRAMBLE is a new feature for DCE 11+ but
>>> it was programmed unconditionally for every DCE generation.
>>> On the other hand, dc=0 never programmed it.
>>>
>>> Change LTE_340MCSC_SCRAMBLE programming to do it only for
>>> DCE 11.0 or newer.
>>>
>>> v1: Narrowed down testing on DCE 8.3.
>>> v2: Cover DCE 6/8/10.
>>> v3: Use the Fixes: commit suggested by sashiko
>>>
>>> Signed-off-by: Zoltán Böszörményi <zboszor@gmail.com>
>>> Assisted-by: LLM
>>> Fixes: 4a36fcbaec4e ("drm/amd/display: correct stream
>>> LTE_340MCSC_SCRAMBLE value")
>>> Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6018
>>> ---
>>>   drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c | 3 ++-
>>>   1 file changed, 2 insertions(+), 1 deletion(-)
>>>
>>> diff --git
>>> a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
>>> b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
>>> index 362a3c6ce7e3..2d4c2c0c98ba 100644
>>> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
>>> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_connector.c
>>> @@ -1617,7 +1617,8 @@ create_stream_for_sink(struct drm_connector
>>> *connector,
>>>       stream->dm_stream_context = aconnector;
>>>         stream->timing.flags.LTE_340MCSC_SCRAMBLE =
>>> -        connector-
>>>> display_info.hdmi.scdc.scrambling.low_rates;
>>> +        connector-
>>>> display_info.hdmi.scdc.scrambling.low_rates &&
>>> +        sink->ctx->dce_version >= DCE_VERSION_11_0;
>>>         list_for_each_entry(connector_mode, &connector->modes, head)
>>> {
>>>           /* Search for preferred mode */
>

