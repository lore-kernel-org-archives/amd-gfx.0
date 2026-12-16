Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A890A606A32C
	for <amd-gfx@archiver.kernel.org>; Wed, 16 Dec 2026 16:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2JdU/rej;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UfVo8x2V;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=nHmZLYFs;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=D1rzgBoa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3C5A3112AA1;
	Wed, 16 Dec 2026 16:13:01 +0000 (UTC)
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED11D112AAD;
 Wed, 16 Dec 2026 16:12:49 +0000 (UTC)
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id EAA1721CC5;
 Wed, 16 Dec 2026 16:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797437568; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=81eMk4D3RwA/gqE4bJYoo3zB9uTl+gouimOhOkOX6Bw=;
 b=2JdU/rejVOSUAcWDZNh+AtT6GJDl51Un93fH+BwkfjfNBdYVL6QSBiqp94R7FuOce3kWwD
 sxEccgq2ncREet9D2lquN2orLWKXNdJsFRMB/BULW04Pm2IdVcUWStEZYlNg8saM1S38Nm
 5PTEwov9Fy2TC0fSk6RmKQDU6faBkjA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797437568;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=81eMk4D3RwA/gqE4bJYoo3zB9uTl+gouimOhOkOX6Bw=;
 b=UfVo8x2VH1wThrgPM5Osu+qrhoK25em7UvYlrW9wlYsiTlRbJWSFE6Vf0mMGaBfaQWt1pd
 Ge68lOPCqlkVI/CQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1797437566; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=81eMk4D3RwA/gqE4bJYoo3zB9uTl+gouimOhOkOX6Bw=;
 b=nHmZLYFs56hypMljKlS/9XgL0CjByuYrlt/RM1iNkCmlbm/a4EOpFP2GPiEbGGAwVjlPJ9
 PbmOeBm8s3q8Vx2KFICezZA6XXO7gN2m9oRjYthWkLmgSlbwwCH1FJDGjsu5xgpIKaNJqS
 RdZySQn4a/x0af5VhgJlvC29eQicseU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1797437566;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=81eMk4D3RwA/gqE4bJYoo3zB9uTl+gouimOhOkOX6Bw=;
 b=D1rzgBoa8Nl/6JMqE3sIUq5IVVY5xDzJAHqu6LvYvOOtsae92FnBfc2FVO2mPgVjQviz2P
 MvqRIq/8L7YVnJAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
 (No client certificate requested)
 by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0AD1713505;
 Wed, 16 Dec 2026 16:12:45 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
 by imap1.dmz-prg2.suse.org with ESMTPSA id 3ky+N3y4Imv3EAAAD6G6ig
 (envelope-from <tzimmermann@suse.de>); Wed, 16 Dec 2026 16:12:45 +0000
Message-ID: <4d043cf3-57d1-42a7-9796-0cce4c6a4698@suse.de>
Date: Wed, 16 Dec 2026 17:12:44 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 07/15] drm/damage-helper: Do not alter damage clips on
 modeset, but ignore them
To: =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
Cc: mripard@kernel.org, maarten.lankhorst@linux.intel.com,
 airlied@redhat.com, airlied@gmail.com, simona@ffwll.ch, admin@kodeit.net,
 gargaditya08@proton.me, paul@crapouillou.net, jani.nikula@linux.intel.com,
 mhklkml@zohomail.com, zack.rusin@broadcom.com,
 bcm-kernel-feedback-list@broadcom.com, harry.wentland@amd.com,
 sunpeng.li@amd.com, siqueira@igalia.com, alexander.deucher@amd.com,
 rodrigo.vivi@intel.com, joonas.lahtinen@linux.intel.com,
 tursulin@ursulin.net, javierm@redhat.com, dmitry.osipenko@collabora.com,
 gurchetansingh@chromium.org, olvaffe@gmail.com,
 dri-devel@lists.freedesktop.org, linux-hyperv@vger.kernel.org,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-mips@vger.kernel.org, virtualization@lists.linux.dev,
 amd-gfx@lists.freedesktop.org
References: <20260610152505.260172-1-tzimmermann@suse.de>
 <20260610152505.260172-8-tzimmermann@suse.de> <axNGjVDqcPbrEbxf@intel.com>
Content-Language: en-US
From: Thomas Zimmermann <tzimmermann@suse.de>
Autocrypt: addr=tzimmermann@suse.de; keydata=
 xsBNBFs50uABCADEHPidWt974CaxBVbrIBwqcq/WURinJ3+2WlIrKWspiP83vfZKaXhFYsdg
 XH47fDVbPPj+d6tQrw5lPQCyqjwrCPYnq3WlIBnGPJ4/jreTL6V+qfKRDlGLWFjZcsrPJGE0
 BeB5BbqP5erN1qylK9i3gPoQjXGhpBpQYwRrEyQyjuvk+Ev0K1Jc5tVDeJAuau3TGNgah4Yc
 hdHm3bkPjz9EErV85RwvImQ1dptvx6s7xzwXTgGAsaYZsL8WCwDaTuqFa1d1jjlaxg6+tZsB
 9GluwvIhSezPgnEmimZDkGnZRRSFiGP8yjqTjjWuf0bSj5rUnTGiyLyRZRNGcXmu6hjlABEB
 AAHNJ1Rob21hcyBaaW1tZXJtYW5uIDx0emltbWVybWFubkBzdXNlLmRlPsLAjgQTAQgAOAIb
 AwULCQgHAgYVCgkICwIEFgIDAQIeAQIXgBYhBHIX+6yM6c9jRKFo5WgNwR1TC3ojBQJftODH
 AAoJEGgNwR1TC3ojx1wH/0hKGWugiqDgLNXLRD/4TfHBEKmxIrmfu9Z5t7vwUKfwhFL6hqvo
 lXPJJKQpQ2z8+X2vZm/slsLn7J1yjrOsoJhKABDi+3QWWSGkaGwRJAdPVVyJMfJRNNNIKwVb
 U6B1BkX2XDKDGffF4TxlOpSQzdtNI/9gleOoUA8+jy8knnDYzjBNOZqLG2FuTdicBXblz0Mf
 vg41gd9kCwYXDnD91rJU8tzylXv03E75NCaTxTM+FBXPmsAVYQ4GYhhgFt8S2UWMoaaABLDe
 7l5FdnLdDEcbmd8uLU2CaG4W2cLrUaI4jz2XbkcPQkqTQ3EB67hYkjiEE6Zy3ggOitiQGcqp
 j//OwE0EWznS4AEIAMYmP4M/V+T5RY5at/g7rUdNsLhWv1APYrh9RQefODYHrNRHUE9eosYb
 T6XMryR9hT8XlGOYRwKWwiQBoWSDiTMo/Xi29jUnn4BXfI2px2DTXwc22LKtLAgTRjP+qbU6
 3Y0xnQN29UGDbYgyyK51DW3H0If2a3JNsheAAK+Xc9baj0LGIc8T9uiEWHBnCH+RdhgATnWW
 GKdDegUR5BkDfDg5O/FISymJBHx2Dyoklv5g4BzkgqTqwmaYzsl8UxZKvbaxq0zbehDda8lv
 hFXodNFMAgTLJlLuDYOGLK2AwbrS3Sp0AEbkpdJBb44qVlGm5bApZouHeJ/+n+7r12+lqdsA
 EQEAAcLAdgQYAQgAIAIbDBYhBHIX+6yM6c9jRKFo5WgNwR1TC3ojBQJftOH6AAoJEGgNwR1T
 C3ojVSkIALpAPkIJPQoURPb1VWjh34l0HlglmYHvZszJWTXYwavHR8+k6Baa6H7ufXNQtThR
 yIxJrQLW6rV5lm7TjhffEhxVCn37+cg0zZ3j7zIsSS0rx/aMwi6VhFJA5hfn3T0TtrijKP4A
 SAQO9xD1Zk9/61JWk8OysuIh7MXkl0fxbRKWE93XeQBhIJHQfnc+YBLprdnxR446Sh8Wn/2D
 Ya8cavuWf2zrB6cZurs048xe0UbSW5AOSo4V9M0jzYI4nZqTmPxYyXbm30Kvmz0rYVRaitYJ
 4kyYYMhuULvrJDMjZRvaNe52tkKAvMevcGdt38H4KSVXAylqyQOW5zvPc4/sq9c=
In-Reply-To: <axNGjVDqcPbrEbxf@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-13.29 / 50.00]; SUSE_INTERNAL_BYPASS(-9.00)[];
 BAYES_HAM(-3.00)[100.00%]; NEURAL_HAM_LONG(-1.00)[-1.000];
 NEURAL_HAM_SHORT(-0.20)[-1.000]; MIME_GOOD(-0.10)[text/plain];
 XM_UA_NO_VERSION(0.01)[]; TO_MATCH_ENVRCPT_ALL(0.00)[];
 FREEMAIL_ENVRCPT(0.00)[gmail.com];
 DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
 MIME_TRACE(0.00)[0:+]; ARC_NA(0.00)[];
 RCPT_COUNT_TWELVE(0.00)[31];
 FREEMAIL_CC(0.00)[kernel.org,linux.intel.com,redhat.com,gmail.com,ffwll.ch,kodeit.net,proton.me,crapouillou.net,zohomail.com,broadcom.com,amd.com,igalia.com,intel.com,ursulin.net,collabora.com,chromium.org,lists.freedesktop.org,vger.kernel.org,lists.linux.dev];
 R_RATELIMIT(0.00)[to_ip_from(RLq3cifbxyhc6qbbynzfc6amns)];
 TO_DN_SOME(0.00)[]; FROM_EQ_ENVFROM(0.00)[];
 FROM_HAS_DN(0.00)[]; RCVD_TLS_ALL(0.00)[];
 RCVD_COUNT_TWO(0.00)[2]; RCVD_VIA_SMTP_AUTH(0.00)[];
 MID_RHS_MATCH_FROM(0.00)[];
 DBL_BLOCKED_OPENRESOLVER(0.00)[intel.com:email, imap1.dmz-prg2.suse.org:helo,
 suse.com:url, suse.de:email]
X-Spam-Score: -13.29
X-Spam-Level: 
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi

Am 05.12.26 um 00:12 schrieb Ville Syrjälä:
> On Wed, Jun 10, 2026 at 05:18:23PM +0200, Thomas Zimmermann wrote:
>> User space supplies rectangles for damage clipping in a plane property.
>> For full mode sets, drivers still require a full plane update. In this
>> case, leave the information as-is and set the ignore_damage_clips flag
>> instead. The damage iterator will later ignore any damage information.
>>
>> Leaving the damage information as-is might be helpful to drivers that
>> benefit from this information even on full modesets (e.g., for cache
>> management). It will also help with consolidating the damage-handling
>> logic.
>>
>> Also add a new unit test that evaluates the ignore_damage_clips flag. It
>> sets two damage clips plus the flag and tests if the reported damage
>> covers the entire framebuffer.
>>
>> v5:
>> - clear ignore_damage_clips in a separate patch (Javier)
>> v4:
>> - slightly reword the commit description
>>
>> Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
>> Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
>> Acked-by: Zack Rusin <zack.rusin@broadcom.com>
>> ---
>>   drivers/gpu/drm/drm_damage_helper.c           |  6 ++--
>>   .../gpu/drm/tests/drm_damage_helper_test.c    | 28 +++++++++++++++++++
>>   2 files changed, 30 insertions(+), 4 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/drm_damage_helper.c b/drivers/gpu/drm/drm_damage_helper.c
>> index 74a7f4252ecf..945fac8dc27b 100644
>> --- a/drivers/gpu/drm/drm_damage_helper.c
>> +++ b/drivers/gpu/drm/drm_damage_helper.c
>> @@ -78,10 +78,8 @@ void drm_atomic_helper_check_plane_damage(struct drm_atomic_commit *state,
>>   		if (WARN_ON(!crtc_state))
>>   			return;
>>   
>> -		if (drm_atomic_crtc_needs_modeset(crtc_state)) {
>> -			drm_property_blob_put(plane_state->fb_damage_clips);
>> -			plane_state->fb_damage_clips = NULL;
>> -		}
>> +		if (drm_atomic_crtc_needs_modeset(crtc_state))
>> +			plane_state->ignore_damage_clips = true;
> OK, so this part I like in that it stops clobbering the uapi state.
>
> However what I was suggesting earlier that you could take this further
> and just store the final merged damage into plane_state, at
> which point drivers could just stop calling the merge() function
> themselves. But maybe there's some reason that doesn't work for some
> driver. Shrug.
>
> Regardless this one is
> Reviewed-by: Ville Syrjälä <ville.syrjala@linux.intel.com>

Thanks a lot.

>
> But for i915/xe I think we'll want to just hand roll it all. The
> uapi damage is just a very early starting point for us, after which
> the path forks into two completely separate directions (FBC vs. PSR),
> each of which operate in various different hardware coordinate spaces.
> Or that's my plan anyway, the current state of the code is not great.

Two use cases exist for damage data in other drivers: depending on 
hardware features, either the driver wants to use the framebuffer 
rectangles directly, or the processed per-plane rectangles. Our current 
damage iterators provides the latter, but only half-baked.

Please see your inbox for the series at [1]. It adds a framebuffer 
damage iterator that returns the framebuffer damage without considering 
the plane state. It converts the existing damage iterator plus affected 
drivers to use it. I'd assume you'd need something like this for i915/xe 
as well.

[1] 
https://lore.kernel.org/dri-devel/20261216160334.63561-1-tzimmermann@suse.de/

Best regards
Thomas


>
>>   	}
>>   }
>>   EXPORT_SYMBOL(drm_atomic_helper_check_plane_damage);
>> diff --git a/drivers/gpu/drm/tests/drm_damage_helper_test.c b/drivers/gpu/drm/tests/drm_damage_helper_test.c
>> index 0df2e1a54b0d..64f038a62ffe 100644
>> --- a/drivers/gpu/drm/tests/drm_damage_helper_test.c
>> +++ b/drivers/gpu/drm/tests/drm_damage_helper_test.c
>> @@ -603,6 +603,33 @@ static void drm_test_damage_iter_damage_not_visible(struct kunit *test)
>>   	KUNIT_EXPECT_EQ_MSG(test, num_hits, 0, "Should not return any damage.");
>>   }
>>   
>> +static void drm_test_damage_iter_damage_ignore(struct kunit *test)
>> +{
>> +	struct drm_damage_mock *mock = test->priv;
>> +	struct drm_atomic_helper_damage_iter iter;
>> +	struct drm_property_blob damage_blob;
>> +	struct drm_mode_rect damage[2];
>> +	struct drm_rect clip;
>> +	u32 num_hits = 0;
>> +
>> +	set_plane_src(&mock->old_state, 0, 0, 1024 << 16, 768 << 16);
>> +	set_plane_src(&mock->state, 0, 0, 1024 << 16, 768 << 16);
>> +	/* 2 damage clips, but ignore them. */
>> +	set_damage_clip(&damage[0], 20, 30, 200, 180);
>> +	set_damage_clip(&damage[1], 240, 200, 280, 250);
>> +	set_damage_blob(&damage_blob, &damage[0], sizeof(damage));
>> +	set_plane_damage(&mock->state, &damage_blob);
>> +	mock->state.ignore_damage_clips = true;
>> +	drm_atomic_helper_damage_iter_init(&iter, &mock->old_state, &mock->state);
>> +	drm_atomic_for_each_plane_damage(&iter, &clip) {
>> +		if (num_hits == 0)
>> +			check_damage_clip(test, &clip, 0, 0, 1024, 768);
>> +		num_hits++;
>> +	}
>> +
>> +	KUNIT_EXPECT_EQ_MSG(test, num_hits, 1, "Should return full-framebuffer damage.");
>> +}
>> +
>>   static struct kunit_case drm_damage_helper_tests[] = {
>>   	KUNIT_CASE(drm_test_damage_iter_no_damage),
>>   	KUNIT_CASE(drm_test_damage_iter_no_damage_fractional_src),
>> @@ -625,6 +652,7 @@ static struct kunit_case drm_damage_helper_tests[] = {
>>   	KUNIT_CASE(drm_test_damage_iter_damage_one_outside),
>>   	KUNIT_CASE(drm_test_damage_iter_damage_src_moved),
>>   	KUNIT_CASE(drm_test_damage_iter_damage_not_visible),
>> +	KUNIT_CASE(drm_test_damage_iter_damage_ignore),
>>   	{ }
>>   };
>>   
>> -- 
>> 2.54.0

-- 
--
Thomas Zimmermann
Graphics Driver Developer
SUSE Software Solutions Germany GmbH
Frankenstr. 146, 90461 Nürnberg, Germany, www.suse.com
GF: Stefan Gaiser, Jochen Jaser, Abhinav Puri, (HRB 36809, AG Nürnberg)


