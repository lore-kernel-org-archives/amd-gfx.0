Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD0F606A31D
	for <amd-gfx@archiver.kernel.org>; Tue, 15 Dec 2026 19:52:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VkyGxZ5p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 093D610E73E;
	Tue, 15 Dec 2026 19:52:38 +0000 (UTC)
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com
 [209.85.210.54])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B353C10ED8C
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 19:52:31 +0000 (UTC)
Received: by mail-ot1-f54.google.com with SMTP id
 46e09a7af769-86617ea9becso48476a34.0
 for <amd-gfx@lists.freedesktop.org>; Tue, 15 Dec 2026 11:52:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797364351; cv=none;
 d=google.com; s=arc-20260327;
 b=miAAP3sRHyCTSGU2pZYNBzS2bLvjrlClnCLyVMpP7QS3oqrlcHs2NP1DHDzyCc4QoM
 42WdueJdxYygIKFAG/s3IMXmWwORTLV6x8GWUIEp+Vf6JnNQO1BC1QzKdVb6jTUwYJpT
 CggDbolj3UkV3wJ+LJg5B5NKQB0JkmOaQXeXeqz4LfMTq7TNC0eUbt+LdftoHqkgnCyp
 +3bKOnTBNynpzPqPtBzSaMx6BPRdLFrLkL22alIIA2CSQ97H0m8pcKbhFgfjyHiy7QqE
 /4fsmT1B0z6UXJ1DJWqKIqbefbLMvxVQpHP4OjuoIZe8cmLzk6E5CrJVvUB0h5qogH5c
 bisQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Tcp+5nJP2NRIzczxbDgGZTAfZ2dkvhyR6KqbuGIrScg=;
 fh=j2WIuvguuKfU+4tZBRWvHrSARz3SIBzCrX0Qm6+eU2U=;
 b=N2GQs+p66oJTqIJtjs3sCfQMAoCk/vaRvJUhTMXvj5TphiBVK4oHMwcAGiI0G8OvYt
 A1jz0nVl5tuIwKKIQkBcqBsQB5gL1jspM4BLXLiVHDN5C3N29zrrPWeKdB+r/fHgoa+z
 1uJdKTpT+xRa2eGOAHx2+1eBELu4pj5e7eiym6HBSXc5nr3s03sLG5bd7SN65WJyXL0O
 v0KW1cKrz6UeYdXYkY2dKVy0G5n5HtDVG6sNQWXc9IjOEOYuZ7DvnDGR0/G6OG8aGmA3
 leH2C8NFGuVoEJHGTqDH1z/wmk3/si7RiMpLILwq5Hh7oBlZyII3lUmQf3waaAVSvg4A
 WfHA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797364351; x=1797969151; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Tcp+5nJP2NRIzczxbDgGZTAfZ2dkvhyR6KqbuGIrScg=;
 b=VkyGxZ5pldg4ZQhUsZi5SVabFAIUyxq1AaMl7VvV49DhEDU2XVk/Z/OmcejRSG2re1
 AOP/cHa02W6qG15MCgbddpXCdZq/3Kmd/UZTfLn1BmEh19BB/P0fXP3Msd4ifSeampFb
 WdZNnLTLuLYfGxndDClhEbP5eTZvgBk0ZSAH+Aeuu2ssx5USUrOypwsYy/5MMHLYu36o
 0baCrXp8gPuo/iNVgC/Yt2yPqb1+27OZOK6wWDjPK6+COSjYawUjzD2Gg1wJjL4YbwAB
 qjbXHEoLPa8lTWV2Zjb8K5+KlR6zn7I2o/v4MILDXbTdQcDmzw/GIjs1r+q5tMrUNLvl
 ijEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797364351; x=1797969151;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Tcp+5nJP2NRIzczxbDgGZTAfZ2dkvhyR6KqbuGIrScg=;
 b=ef6OsB2oon1RlfYBK8ynuNs7c8n2n6cYXAt8aWExv15Z8xc/k4hiS4/9cDr+fIsZHt
 UA4mIcFvk3b6dUUkQRolASBq4+d53oPqfBVD20jvqam/Mdz/IhLdDKLr8thd+PEWJBCD
 3tSRcMOQttU6DGaaboRVK3d8xqrwS/vTHtNs7VaRPsPlrNp6FE6FwXMuZFHvPgZblOSz
 oV0Po2MRSYzrrsL/o8pVqHU+mJAlVPP2FJPWQoqf/5aujqDJ/6k4LXofrPTC46t8beBR
 bA5q5VTLcjnNVq6jgrZUDaOrCvR5lGipdwFSjQbxJWLtQeXm2mfB0RkDxa0OPYmqX7fE
 cN5w==
X-Gm-Message-State: AB4q+uGCrvxaua4JMU/d5G4MIQzZnCOzUFHzD6ZSOTDAotu2NsXfvCd+
 Wjy0MqACi4xHlNk6LZtA/eEmkORSmPqUa9xWfAlUzhYtqPjwwRGZvwLK9WL3H6bBRXbxqMpBy8G
 KX9fb6bb35WeIEws7go8jRixA05jvblE=
X-Gm-Gg: AZFdTZdUpa1AltglwISFw7/jt2Nx6o7m0GDtBGb2OeybNN7+OfSmpDPYTkxb6tSATJf
 PENXJzK6caUTqjBiOQq8CrvZEswBNxikI23/oZOEFtOR5eAClSse9Lo+ZrgbvLA4sE+Xj67dKdJ
 9LsS5ZUmJu/Vb6+kRLjczBckJvO5naXJ0//F+GbkTe2vJUqYg7z5FC6b86Xn6CF28e9NQ50dM16
 5XZSuiFH45UBclgwGEAyBC4dj574VE/84zxJ4buZzdBru7uuTijvB0LQMeHf1Pjgb5Qp8OhRp/o
 ihmop4hpEwYN2ZEQpsgbfuNqCSC5lBxyaenva64hG/B8JC/yf6dn++0SluW5SLXPgenPGXojHyw
 /M1uIA8VIm/7YyJylRr6YIbdU7PqZurS5NHmwfNzVzbYAYrBHP9aD3CWDCEovx+1sKWezjUAW83
 c4Sz/qXzqWEVN+TjQ8Uhz7w+m51+sBKlUGvqaV4TnyBoDEYF38jUVr5DjYIGZR/ZMpjZ+h2k/9T
 iBdhyAv
X-Received: by 2002:a05:6830:8297:b0:863:92f8:b6c6 with SMTP id
 46e09a7af769-866196ba098mr643662a34.3.1797364350788; Tue, 15 Dec 2026
 11:52:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <d3c0cac5-f44e-4fea-a99f-db0f40f9f840@amd.com>
 <20261215152749.1342-1-anaathan@amd.com>
 <20261215152749.1342-2-anaathan@amd.com>
In-Reply-To: <20261215152749.1342-2-anaathan@amd.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Tue, 15 Dec 2026 14:52:19 -0500
X-Gm-Features: Aa3M54ryIhTWfnkC9zUep_cpvP_KJEafhyqfRwpu-2sNJgCib6EZXpQyWPcO9rk
Message-ID: <CADnq5_MQFgveE=EDp05H6if41yztezBzhCJqXjFp9Nrm-4iWXA@mail.gmail.com>
Subject: Re: [RFC PATCH 1/3] drm/amdgpu: re-allow DF cstates after runtime PM
 resume
To: Abishek Naathan <anaathan@amd.com>, Kenneth Feng <kenneth.feng@amd.com>, 
 "Wang, Yang(Kevin)" <KevinYang.Wang@amd.com>
Cc: amd-gfx@lists.freedesktop.org, alexander.deucher@amd.com, 
 mario.limonciello@amd.com, Maharshii.Patel@amd.com, christian.koenig@amd.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 10:28=E2=80=AFAM Abishek Naathan <anaathan@amd.com>=
 wrote:
>
> When amdgpu_device_ip_suspend_phase1() is called, it disallows DF
> cstates and only allows them again on its error path. After S3 or a
> reset the SMU is reloaded, which clears it, but with runtime PM in
> BACO/BAMACO the SMU stays alive and keeps DF cstates disallowed after
> every runtime resume. On an RX 9070 (SMU 14.0.2) this costs approx 6W at
> idle (8W before a single runtime BACO cycle, 14W after) with all
> clocks unchanged, and it stays that way until the next reboot.
>
> Allow DF cstates again once the IPs are resumed from runtime PM.
>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Abishek Naathan <anaathan@amd.com>
> ---
>  drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 7 +++++++
>  1 file changed, 7 insertions(+)
>
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm=
/amd/amdgpu/amdgpu_device.c
> index 557292ea2..d30f1d8a4 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
> @@ -4846,6 +4846,13 @@ int amdgpu_device_resume(struct drm_device *dev, b=
ool notify_clients)
>                 goto exit;
>         }
>
> +       /*
> +        * amdgpu_device_ip_suspend_phase1() disallowed DF cstates. A res=
et or
> +        * SMU reload clears that, but BACO keeps the SMU alive.
> +        */
> +       if (adev->in_runpm)
> +               amdgpu_dpm_set_df_cstate(adev, DF_CSTATE_ALLOW);
> +

I think Sashiko is correct that this probably needs a fixes tag:
Fixes: b31d6ada8346 ("drm/amd/pm: disable cstate feature for gpu reset
scenario")

Additionally, I don't think you need the in_runpm check.  I presume it
should be done on resume in general for symmetry with suspend.

Alex

>         if (amdgpu_device_has_vkms_modeset(adev)) {
>                 r =3D drm_mode_config_helper_resume(dev);
>                 if (r)
> --
> 2.43.0
>
