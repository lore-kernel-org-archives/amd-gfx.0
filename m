Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2078F606A31D
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 11:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GbaC6BL+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADCAB10E16A;
	Wed, 16 Dec 2026 11:25:56 +0000 (UTC)
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com
 [209.85.128.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15A5A10E1D7
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 11:25:51 +0000 (UTC)
Received: by mail-wm1-f48.google.com with SMTP id
 5b1f17b1804b1-4bd8159a322so15636435e9.1
 for <amd-gfx@lists.freedesktop.org>; Wed, 16 Dec 2026 03:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797420349; x=1798025149; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=dBPGev4B9gpqhUvZNmPv0NPCvbA3OEPqjRnQF3Uu7kc=;
 b=GbaC6BL+dCzTOW+cjAC17nfgEVv+/PAvJ2Kn95MPoi7gRdP5f8SdklC2c6LANcK4Kg
 VxovWfiZ6J+HwH7m0FDYdOOKxEH8fgNSEcyO5c7beoynaLxOfReExi5a/egUX9xM0N6H
 EbYFo4ak8z5uKUOlEiSXM46zuk/9fyi75J/uhQxEb3DhSjHRRcexOt0h8/qM2Sebycm0
 tvCvjF6xq7PVao55p3n+gUqwNMj9P+RYR6Qf4IxsgM+IWxkKGI9r5yt7uCM8KVvr9g6G
 wswVUs0vSo76zYIP0ueEB6wR6GIc7kPKtTvVdrEvLjjnlxtKlLyipLSYMR07yfx2kKtp
 nivA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797420349; x=1798025149;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dBPGev4B9gpqhUvZNmPv0NPCvbA3OEPqjRnQF3Uu7kc=;
 b=dG0w+0lXZTn0K8XdrbCwyuw9XrClwzM8ELifxotE/0D9i/wxbFBUK0tvKj7dswGHnx
 SklyjpZwwXJ1VqNCyG7F+d0rEyp9mS1wkdEOemm8lU2WiynZ5zjxCXhm7l3LgQcbPN4+
 zVZ5tMqXzxKwGIxyyjb+fUaVzAso0OALfXRpnsRYJkZJpCE+bE1cYTxjtONY0ekJGRus
 pmnDp3L2CsdwDAXYZ1enOoRI8EL8EnCyGIzNyN/p9Zz2TP9O2XxK4/2Nc28jswWgqWCi
 Ewp0sm2NBu/M5L9GHEMxl4paNOaTCU30r4FxH/ez4nBi1436Dq4f4Mo922Uk0z5zIVoT
 w8Cg==
X-Forwarded-Encrypted: i=1;
 AL+hErFTy/R9MzZ1zqf5FFbt0tyT4mgKBtY998fh3Yri7HTPP3keNTmz0c9lrLbXVjY5SO6Ya+Th2NSD@lists.freedesktop.org
X-Gm-Message-State: AB4q+uECqhRMD6mdVvo96JTFHlYhGiD0D/d62GW8zN4bqcXXgZZ1Ck3Q
 zKylR/fCS+6pnQaJ+vM4z1uXd+qJO1ikCjIhVsQoBjC6dWemRGQo5qm/pSpxdg==
X-Gm-Gg: AZFdTZcPqwpPxnwB7oCOJ/42usB6nlvxs5L81fAqb4Xsk2jXEPG5gMqSiM/MJg6MNI4
 bcfktxNimAKGI3xNZPiJmK57UqvSIH0PJXVkqMsj4TUyadoSRNvHgVrNYzuWItiAh8NtfiKUTmU
 EczNQMzX7K6T9wfw5k+1a22/RYF6+XIgWtIY+lRuRw5beQ8pPd0GQZXOPZtCwkRPDK7XcLec1Vz
 7Is65hXeHxDG8FKU8HX1DyfEvK5VcSWbC2dnL/GB/RwOCGvd4p67jXhpkssQa4iQJABgULmFKI7
 jyCXdrgKt8IfyGw9YT19NP4sQ43cHEwArziVIHXeu9BmeC+HM2FhgHnkAHCI8ZuAnR4FMOFlLDS
 sQ2bttBs1lh1Sjz34JgZt3+AY0mWz63xCESrZ99yvndj4DQEQpTxrbJjkEza1kB3T6XkiPfvqeK
 nEplmyIlqT69NWOooM065iaC/Z/kCx0kkKkkcj2HZ3UDwGERLmbOC8JBqbEwDuKd+XebgZ32STP
 TsV9ztoPDnErAcSH80th9QKG1XjYcLpq6iVDTlhuiS9DD7a3EtNw9ITephZcsMuwtYs7UDNl1a0
 7oV5raIdOJ+Tge9iDlqnEnWWXL2hOgtWfvQKNe9QAJa5ZrH5p+54QuLA8o+MsnkoN7f/bugmuH1
 TtNKk6g==
X-Received: by 2002:a05:600c:37c4:b0:4bc:3a74:5cda with SMTP id
 5b1f17b1804b1-4bd936bf338mr35165575e9.10.1797420349175; 
 Wed, 16 Dec 2026 03:25:49 -0800 (PST)
Received: from [192.168.2.123] (95C81074.dsl.pool.telekom.hu. [149.200.16.116])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd92876c72sm50442985e9.2.2026.12.16.03.25.48
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 03:25:48 -0800 (PST)
Message-ID: <5c8ef2d5-33dd-4200-a2ee-f2f210d13ae9@gmail.com>
Date: Wed, 16 Dec 2026 12:25:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] drm/amd/display: Preserve link state across same-sink
 HDMI HPD debounce
To: sashiko-reviews@lists.linux.dev, amd-gfx@lists.freedesktop.org
References: <20261214150703.1702299-1-zboszor@gmail.com>
 <sashiko-outbox-268876@kernel.org>
Content-Language: en-US
From: =?UTF-8?B?QsO2c3rDtnJtw6lueWkgWm9sdMOhbg==?= <zboszor@gmail.com>
In-Reply-To: <sashiko-outbox-268876@kernel.org>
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
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

2026. 12. 14. 16:31 keltezéssel, sashiko-bot@kernel.org írta:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] drm/amd/display: GPU reset deadlock on dc_lock in
>    handle_hpd_irq_helper()
> - [High] drm/amd/display: restoring link_state_valid breaks HDMI FRL
>    verification
> - [Medium] drm/amd/display: stale hdmi_prev_link_state_valid TOCTOU
>    across debounce
> - [Medium] drm/amd/display: link_state_valid restore skips HDMI 2.0 SCDC
>    re-enable
> - [Low] drm/amd/display: missing Fixes trailer for HDMI HPD filter
>    commit
> --
>
> commit 194d03b4835dd67c4f4a45f080812173f98924f3
> Author: Zoltán Böszörményi <zboszor@gmail.com>
>
>> drm/amd/display: Preserve link state across same-sink HDMI HPD debounce
>>
>> dc_link_detect() clears link_state_valid when a sink reconnects, even if
>> the same sink comes back with an identical EDID. After the HDMI HPD
>> debounce worker recognised an unchanged sink it only suppressed the
>> hotplug event, so the next commit still saw an invalid link and fully
>> restarted the stream, interrupting TMDS on sinks that briefly pulse HPD.
>>
>> Cache link_state_valid when the disconnect is deferred and restore it
>> after re-detection if the sink is unchanged.
>>
>> Add a KUnit case for the restore helper.
>>
>> Signed-off-by: Zoltán Böszörményi <zboszor@gmail.com>
>> Link: https://gitlab.freedesktop.org/drm/amd/-/work_items/6018
>> Co-authored-by: Copilot
> [Severity: Low]
> This fixes a bug in the HDMI HPD debounce filter where same-sink reconnects
> still restarted the stream.  Should this include:
>
>    Fixes: c918e75e1ed9 ("drm/amd/display: Add an HPD filter for HDMI")
>
> [ ... ]
>
>> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
>> index 58470dd5a074b..30db276ec78b4 100644
>> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
>> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_irq.c
>> @@ -1292,6 +1292,18 @@ STATIC_IFN_KUNIT bool are_sinks_equal(const struct dc_sink *sink1, const struct
>>   }
>>   EXPORT_IF_KUNIT(are_sinks_equal);
>>   
>> +STATIC_IFN_KUNIT bool amdgpu_dm_restore_link_state_if_sink_unchanged(
>> +	struct dc_link *link, const struct dc_sink *prev_sink,
>> +	bool prev_link_state_valid)
>> +{
>> +	if (!are_sinks_equal(link->local_sink, prev_sink))
>> +		return false;
>> +
>> +	link->link_state_valid = prev_link_state_valid;
>> +	return true;
>> +}
>> +EXPORT_IF_KUNIT(amdgpu_dm_restore_link_state_if_sink_unchanged);
> [Severity: High]
> Can restoring link_state_valid leave HDMI 2.1 FRL-capable displays dark
> after a same-sink HPD debounce?

Disregard this series.

>
> For an HDMI FRL-capable connector and sink, dc_link_detect() runs
> verify_link_capability_destructive(), which blanks active streams via
> link_set_all_streams_dpms_off_for_link() and calls hdmi_frl_verify_link_cap()
> to disable link output and power down the PHY clock source.  In addition,
> when the EDID matches, detect_link_and_local_sink() remaps link->local_sink
> to the same dc_sink pointer cached in hdmi_prev_sink; if FRL verification
> downgrades local_sink->sink_signal in place to SIGNAL_TYPE_HDMI_TYPE_A,
> prev_sink->sink_signal changes too, so are_sinks_equal() still returns true.
>
> Forcing link_state_valid back to true without checking whether the link is
> still active or its signal type changed causes subsequent dc_commit_streams()
> calls to treat the stream as unchanged in streams_changed() and
> apply_ctx_to_hw(), skipping re-enablement of the torn-down hardware link.
>
> [Severity: Medium]
> Does restoring link_state_valid to true skip HDMI 2.0 SCDC re-enablement
> when a sink resets its scrambler state across the HPD drop?
>
> For HDMI 2.0 modes above 340 MHz (or LTE_340MCSC_SCRAMBLE), write_scdc_data()
> only runs from link enable paths such as enable_link_hdmi().  During
> dc_link_detect(), read_scdc_caps() reads only the SCDC OUI and Device ID and
> never checks TMDS_CONFIG or scrambler status.
>
> If the sink clears SCDC TMDS_Config during a debounced HPD pulse or brief
> replug, restoring link_state_valid to true skips enable_link_hdmi(), leaving
> the GPU transmitting scrambled 1/40 TMDS while the sink expects unscrambled
> 1/10 TMDS and stays dark.
>
> [ ... ]
>
>> @@ -1330,19 +1342,17 @@ void amdgpu_dm_hdmi_hpd_debounce_work(struct work_struct *work)
>>   			reallow_idle = true;
>>   		}
>>   		ret = dc_link_detect(aconnector->dc_link, DETECT_REASON_HPD);
>> +		if (ret)
>> +			fake_reconnect = amdgpu_dm_restore_link_state_if_sink_unchanged(
>> +				aconnector->dc_link, aconnector->hdmi_prev_sink,
>> +				aconnector->hdmi_prev_link_state_valid);
>>   	}
> [Severity: Medium]
> Can hdmi_prev_link_state_valid go stale during the debounce delay and
> clobber link->link_state_valid?
>
> CPU0 (HPD / debounce)             CPU1 (FRL poll)
> handle_hpd_irq_helper()
>    lock(&dm->dc_lock)
>    hdmi_prev_link_state_valid = true
>    unlock(&dm->dc_lock)
>    mod_delayed_work(...)
>                                    hdmi_frl_status_polling_work()
>                                      lock(&dm->dc_lock)
>                                      dc_link_detect(..., RETRAIN)
>                                        link_state_valid = false
>                                      unlock(&dm->dc_lock)
> amdgpu_dm_hdmi_hpd_debounce_work()
>    lock(&dm->dc_lock)
>    dc_link_detect(..., HPD)
>    link_state_valid = true  <-- overwrites false
>    unlock(&dm->dc_lock)
>
> handle_hpd_irq_helper() snapshots link_state_valid and drops both dc_lock
> and hpd_lock up to 5000 ms before the debounce worker runs.  During that
> window, hdmi_frl_status_polling_work() (or an atomic commit enabling the
> stream) can update link_state_valid under dc_lock alone, and the worker
> later overwrites it with the stale snapshot.
>
> Sampling aconnector->dc_link->link_state_valid locally inside
> amdgpu_dm_hdmi_hpd_debounce_work() under its existing dc_lock guard right
> before dc_link_detect() makes the read-detect-restore atomic and removes
> the need for hdmi_prev_link_state_valid.
>
> [ ... ]
>
>> @@ -1435,6 +1446,10 @@ STATIC_IFN_KUNIT void handle_hpd_irq_helper(struct amdgpu_dm_connector *aconnect
>>   		aconnector->hdmi_prev_sink = aconnector->dc_link->local_sink;
>>   		if (aconnector->hdmi_prev_sink)
>>   			dc_sink_retain(aconnector->hdmi_prev_sink);
>> +		scoped_guard(mutex, &adev->dm.dc_lock) {
>> +			aconnector->hdmi_prev_link_state_valid =
>> +				aconnector->dc_link->link_state_valid;
>> +		}
>>   
>>   		/* Schedule delayed detection. */
>>   		if (mod_delayed_work(system_percpu_wq,
> [Severity: High]
> Can acquiring adev->dm.dc_lock here without checking amdgpu_in_reset(adev)
> deadlock GPU reset?
>
> CPU0 (GPU reset)                  CPU1 (HPD work)
> dm_suspend()
>    lock(&dm->dc_lock)
>    amdgpu_dm_irq_suspend()
>      flush_work(&handler->work)
>                                    handle_hpd_irq_helper()
>                                      lock(&dm->dc_lock)  <-- blocks
>
>   *** DEADLOCK ***
>
> During GPU reset, dm_suspend() holds dm->dc_lock across
> amdgpu_dm_irq_suspend(), which flushes all HPD work items.  Unlike the
> sibling else branch in handle_hpd_irq_helper() that guards dc_lock with
> !amdgpu_in_reset(adev), this scoped_guard() acquires dc_lock unconditionally,
> hanging GPU reset recovery until reboot.
>
> Sampling link_state_valid inside amdgpu_dm_hdmi_hpd_debounce_work() under
> its existing dc_lock scope removes the dc_lock acquisition here altogether.
>

