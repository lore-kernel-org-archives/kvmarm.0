Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528958;
	b=nkBNYaIiYc6Ay5P7/HUVp+kh/CD5VaKlPIuumQiccdK40+1CBjMnuEg6dWwlLVgG3DNj
	 gR0xnhifRan0y815Me4Jt4a1soOWKhacksD9lpRYgPAGtWGtT5YBnUxjAOYbUJSB3rbYL
	 6utz93nC+IYYVJLJTOLOCFDojycrMnxkTlc1nrduCzDl8Sid5Y48HFN6swjVRiZ8d3FqA
	 LMEwiYLW0QYV/CqDKYnsQVO9viht6VdpRXAxZcqynBOWlPwvYjqTLk6tCHL+5oOAhkS74
	 REsGfrM5FLw5evHo9XqUUJZXfk0QTTVfwVdfKzjkPjsCiIC2JdKTv08yhr6/sAUxIqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oYdLSQ5qZisZJ2ZcoxXWVFH/5Gf7BSFTeEOd0oj2MUk=;
	b=sJ+yKjqIDbN6cj3ExomAebqK/KebmeYJYBBgMnIKvQ9JyRPetLz2pBI65y6KhgyGSYqp
	 ZPS/DLn/u2blZueJsaNPy8Vw7N6ZjyPn6zLHYYDZW3OPbi9GGL+D1xNvhQTIvuvJqg62T
	 iga8YJMNdmN7VPzANslFepfRPXhqy1+qlmCqDwLX9dpNKtvK8/8ZsqTPEN+2glBPh4uvF
	 R4i/ZbMEc06hz0dk90aGoxQwgTzzdfP2UYMtDY9Tnq9gP19x3fjgMFiTY5LZWkYksn+q+
	 1kwslQ1QZ/Rx+GjMJD/TdvZ2+hXHDszzQN78uEIQ7icOxjTivlfGdSNSdIKl4U2jsCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqDuKJvU;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F5E606A330
	for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 07:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70F5E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AqDuKJvU
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso10591255e9.0
        for <kvmarm@lists.linux.dev>; Mon, 28 Dec 2026 23:22:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528957; x=1799133757; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oYdLSQ5qZisZJ2ZcoxXWVFH/5Gf7BSFTeEOd0oj2MUk=;
        b=AqDuKJvUPfoy5uX+0lWFslZgKNw4FST7yLexStUfCIDZNCRqJGKyk0z1ans7BwMOJA
         Sicr7XPEhMXADGaxPZhFVHY+ABavr7LYK7zdNUjNWN/XhHbBpcbfQh/ASJnY0rXLCAne
         eMC3wkNf+ynC9gdqpdquXMyjeVSyBzdlpGr4mxwZBj5FeLrnsyN1kLAfvV3BlGkbuB5g
         3y18f/jFkduh/YYsWE5TtVpvJl3xuSWUl7OjsiXqj8SO2ahl+991GHF5jSo/hkThE8Iz
         u4A9kgDFYzm3YUV2DIrT4VfBMCB7KJ6EYzJHbxU4VEEuWe+RsLgRd5LiaDOSid+IOY5+
         mfdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528957; x=1799133757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oYdLSQ5qZisZJ2ZcoxXWVFH/5Gf7BSFTeEOd0oj2MUk=;
        b=fZzydAP016rq1TXZSK25CrtkxsbgTvYXNz7PxeD4N/KrnokE1/UnW0s9DgX4KfvmLQ
         RrdXrhqEK/kIvJFvRH+INu89uk8ECm0T5yD3oHdNmlTz1221r5dr1qIoAvU2ZYLKddgi
         ENDS/ZLDds0/tnsJ/WyQLMA44XprmZNapLUMyJmwaqGdGlsERrWBOMUAh5/BexVphIuZ
         uJe1TtHTvBEaBJE7db/lPG0mgADV8/IaS4CuyKbV1s3lrVtgobgbu8kwhQiSw25rTcsw
         Egtg2pnH5CsmIak0Teg9lLYi61aWavDNctcLPqCSiqmP6q9d5GFSpXra7k3a2B9RdGmA
         dPoQ==
X-Gm-Message-State: AB4q+uGz5bDRnZPeaYmo80N5RBUHobi0nbMx5MAf9owYGqP1+3nrWEGK
	KDaN6I4ntII/1858SGyxzGCw895jVHh5P3ZcPRvusuWADLMjHdGoyKc0yu+II95v2hs=
X-Gm-Gg: AZFdTZehanNs3J3G3Ayr/f6UcLiffz0lddyNIxDd5kl2myS5koalqjLpqpoqqrdbqUn
	Y1OaxV1X/AHeH/l7RzSKBbhM3KzZo1QZRefTUCgrubLjUhC32BLAnvzZCNzZaKLJoc9z84Xu75m
	i4xAFqKCFkDkS8L2EsYvrxS0cD7imXP0dKZ2+B4P53Jgr8V6tcDeSUKsZfyIHoJ1iCHL95PwJ32
	T0mIooq+I7ydIGVQ8BWcwaIixXgog6zNz5zG+XDb+xUnoDy9u2JW0ZYlpMdSWoc27/dMGWyhHa0
	iH++CIsCylGOmeOrJZ+8XRIGLIIjSsXwjFLiyKkbGcoEEUOmIDQpEl/qGn8XOi3fMtyAVYsK2fS
	SlL7EZV7hGni2AXRITKysHxrbBhsFAMx69Y3xJz9tpQOHaPjA7dr0TibuNSxaZCCH5iFKPBlebL
	XABsW/OCRFVonvhALqjQnq8sUqe80DxwhXx5riY3Bn12iAUX28BFaWnvc3WuryrqUZbBhdfPogl
	kbnDcrvmWYAxEmueN5klIn7IA0XHZ0sTbQ3g58dZYITU89tFmItl4A1jIqFkLA9Qxt6kLPdjLpR
	jAZd1I2CZGWPa82e24hk1gWw/rX7FHxqSEL3Gy962FgxaJEDP7f5kwOr3HeyHpU1Cw+aBTiFpAK
	YXfFgnDDdeVhIAQ==
X-Received: by 2002:a05:600d:82e3:b0:4bd:d38b:41fa with SMTP id 5b1f17b1804b1-4bdd38b463dmr334592125e9.24.1798528956819;
        Mon, 28 Dec 2026 23:22:36 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.57.171])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm485948485e9.1.2026.12.28.23.22.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:22:36 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: Marc Zyngier <maz@kernel.org>
Cc: kvmarm@lists.linux.dev
Subject: Re: [PATCH v2 1/5] KVM: arm64: timer: Make the cycles to ns conversion overflow safe
Date: Tue, 29 Dec 2026 12:22:32 +0500
Message-ID: <20261229072232.175956-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <87mrppmjvu.wl-maz@kernel.org>
References: 
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, 28 Dec 2026 16:48:21 +0000, Marc Zyngier <maz@kernel.org> wrote:
>
> Why do you think it is OK to get rid of the fractional ns that we
> carefully preserve in the non-overflowing case? What of the value left
> in the previous round?
>
> This feels pretty broken to me.

You are right, it was wrong, and your questions made me look at the
problem again. The patch does not fix anything in practice, so I will
drop it from the next version.

The 64-bit product in cyc2ns() wraps, so the result is the true
remaining time modulo 2^(64 - shift) ns. That is only ever early, never
late, and both kvm_hrtimer_expire() and kvm_bg_timer_expire() already
check the deadline again and rearm the timer. After one early expiry
the next timeout is just under the wrap period (about 36 minutes with a
1GHz counter). The timer would only be wrongly seen as expired if the
result happened to be exactly 0, which I do not expect in practice.

Thanks,
Haseeb
