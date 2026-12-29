Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528942;
	b=2C4XXCsZyP5uTv4ffV/6Hj5X36NuBljh/yzFGZMKBarXYWL+JtQyDa4kHJBaz1r/CIjf
	 +VpPfR3R4ub7vr444eb5SiRPI5KmzjM1AHxVhaJRalRbjx6IxIDr7iYT24c/s2v79P77E
	 f9GLMm4HZdb/g7ixvmEmt2iWkadAuIaglmmGsL9soZgvmQhxqhieYfn7AYXLrRZsKdwPt
	 o3ZIALlTO1UYanPYgo+MhcKnJ0sd5I06Nljs9jSQ1jk+WjnOx8W57EcZFB9d2keBaFLHv
	 0Cm2mhlCHMwjuFuMf0Xscb7qYEH5zfnNjcFOqZ+KLsBT2M241HIMsLZpWHKMYI1nliA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528942;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A1t6HCNxw9uAkkKrWO6nnxMk2ZSzb5ymNO51DN2zIdI=;
	b=kjS4XTSF/uonkXc84g5NQALZYEMPKC+ICrw/I+1gpVe3b28YnmQn4ihtxZr/E60tlmBQ
	 LCcbWquO7VkkZLgwwH78f6lToOz20LckZwU6XK36eBp0qWXb3U+M0B83hx1BjLqTLAVLB
	 eNqjlpp4HscHSJwY0tFPmutV9zULXa9BRNon87idD6XYRWpS5kolTD5heAk34oF2NbUqd
	 V/ogsStgipK2s08eNJA6Yxx7mGDGBz2m0QrEOLdA8lE3y11nqwmM65b7RZSWmnzNF0JG3
	 eACyIkRDh1g7RBb7ArRGgX1xsQ9OPWIzkbipvG8aLC2VhCxQA7mDDL+7rmPynO6pc2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJJ7eZEQ;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D086C606A31F
	for <kvmarm@lists.linux.dev>; Tue, 29 Dec 2026 07:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D086C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sJJ7eZEQ
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so38986165e9.1
        for <kvmarm@lists.linux.dev>; Mon, 28 Dec 2026 23:22:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528940; x=1799133740; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A1t6HCNxw9uAkkKrWO6nnxMk2ZSzb5ymNO51DN2zIdI=;
        b=sJJ7eZEQWabGFhQ//iuzrKPw6xPZAtXYVoqOefkKfOfOsJ1AI/EG9h6aBFnEeSPgY9
         iuKJ95wZDEprInKVnDDM8EbLQKNdle40OFCKEWlLm4nZ10faz4iiCAGqHi9C7hM0ycB0
         I+6jFHYStnGly1xFYqTT6xs9Oc9lGO76jDzCiQm+sBblEw/vLAp/WlP8Sxf1Yfp3q0Hf
         3VJFwunIPMWUPccbRTts30wnKf8qru8K+TA/jSwxP580duVKhP31/sQVYkDo0qIeVKqY
         Z8iU2/xEGDkzf9hKJWHf0KqPqNATTvJT5jVBYibOeSleo+IpzMprjc0B8hqUBYp44b30
         E9bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528940; x=1799133740;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A1t6HCNxw9uAkkKrWO6nnxMk2ZSzb5ymNO51DN2zIdI=;
        b=YojJmmSCLnV6J5qOegkPObY+Ag7Fw9OBpeA4aa/a5dn5deM7oivsaW5R00wQNEy433
         eXIrzMFExq31wSZOKD7i5EqXZpVYiWsjwj8HalVeZx97UY1WDcAQlbsuzStMgFmU0wQ3
         axNfLGzBZpIZqeitz+cYw+UDgsXMJAp4dUMQMiyL5bqmmQXYvJdrIee0Xr9yY59ctzDi
         xMPyLpj6t3bZXC5n4IgdVHyywnXJQKVZGDy2V8zklqTsIACqp46LZ6fKqSQEfet2w/Al
         M6CYsD3Z4ZKrRi2hYBOzJqun4o+QmufJmGFjgabCS8a2pwrz58DwgsGOnALKnW3dBo4L
         DlwA==
X-Gm-Message-State: AB4q+uFmB05G0YeMBsqH4/VewAeNWd5Anlo20qdr9QCZmQmlyPRGSdSi
	wlYTO6SSKNPgvPFmssL4TLt7Gr1rOSKRFy4CtMh6jBG8/K1DYwd/M8Z7Ef5aYNXj+EM=
X-Gm-Gg: AZFdTZfEDNo2B1hUxwpY81pJz7ocRZmFYvVOLXiudUK8fISm2yBQh3N8BrctSv4QKgS
	6h2Y6tzijWu3XWbJusdj/+SflrJGjeDh+Atr2bqI6bYQVxdQAl523I65oCyZecgIK/U6fjz9vhl
	QswEs6S7q3ZcbCqapLipntK6vVOWMkTrca5OBAeTucBEsZfCQeGh667tL/pGR5ziLRxDaVMWjVs
	Wx2A9/5q0evQcD5shSkLhVE4u2XOk7NV8m5aNgGfQlSagHDq2eTQWvWbt5YB5ELq/GNvOAoXEse
	JseUVAgxWfb0Mqh2Q9uXKxJqhbUIk0JjklWVNrgXlzpLmMvsJnhRI403Bizf93JRgL6YRgr6+NN
	nyE5dsGoKs584Xf5aGh6bR7Vdz8xYF1t68hAn8A/ZgSNLlcZfmWkHP1VQUhbBlKM6higolAWdqj
	PIA9Tu3g0KAfRo1Jvo4XZKCwX3OjZ1cpTKvCjHGm/4hUWC6SHwoYf+0EW09mzQ0L4U2KyAmb6EE
	gc8ZLiSusMIF6PElVtzR0h43eVc8Unla9WcT/ZuRlaOmueCSLczvvsuRCUnl3uDdEWKLB865BZ8
	/Z5xCceMKZQvGBVP2I6m9gQa31GFDSgTfWRhjTpR9GU1ruR0tG3u2LRaxJ9vpI+WE23izDZpP1e
	2fwik0a7wwdxLOg==
X-Received: by 2002:a05:600c:8b74:b0:4bc:2528:e971 with SMTP id 5b1f17b1804b1-4bdcf89135amr320823795e9.11.1798528939993;
        Mon, 28 Dec 2026 23:22:19 -0800 (PST)
Received: from PKL-HASEEBA-LT.. ([39.36.57.171])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm524227115e9.3.2026.12.28.23.22.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:22:19 -0800 (PST)
From: Haseeb Ashraf <haseebashraf091@gmail.com>
To: Marc Zyngier <maz@kernel.org>
Cc: kvmarm@lists.linux.dev
Subject: Re: [PATCH v2 0/5] KVM: arm64: Work around AmpereOne timer erratum AC04_CPU_14
Date: Tue, 29 Dec 2026 12:22:11 +0500
Message-ID: <20261229072211.175494-1-haseebashraf091@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <87o6a5mled.wl-maz@kernel.org>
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

On Mon, 28 Dec 2026 16:15:38 +0000, Marc Zyngier <maz@kernel.org> wrote:
>
> AmpereOne always have ECV, doesn't it? So why do we need to care about
> non-ECV boxes for the purpose of this workaround?

Okay, this is not required. I will drop the non-ECV handling.

> More importantly, we already have full timer emulation for the purpose
> of both QC's braindead virtual counter, and the lack of CNTPOFF on
> most machines. Why can't these workarounds be forced on A1? Why do we
> need something new?

Do you mean to re-use the existing broken CNTVOFF and the !CNTPOFF
paths? The series mostly does the same, but as a separate code path
instead of hooking into those. It differs in three ways: it traps with a
zero offset too, as the guest's CVAL must be kept in the vcpu whatever
the offset; it does not need the virtual counter trapped, as CNTVOFF_EL2
works on this CPU; and it limits the distance of the hardware CVAL to
the counter, which the existing paths do not do, but this erratum needs.

For the next version I will fold it into the existing paths, with one
predicate used where has_broken_cntvoff() and has_cntpoff() are tested
today, so that the new logic is limited to that condition and the clamp,
which goes into timer_apply_offset().

If you meant pure hrtimer emulation instead, please say so.

The pKVM patch is still needed. A protected guest always has a zero
offset, so the CNTVOFF workaround never applies to it and its virtual
timer registers are never trapped. It is affected by this erratum like
any other guest, and the scheme needs the registers trapped and the
guest's CVAL kept in the vcpu. For a protected guest that state belongs
to EL2 and the host cannot touch it, so the host-side handlers cannot be
reused. The patch handles the trapped registers in EL2 instead, and is
otherwise self-contained.

> Also, why isn't this coming from the Ampere folks themselves?

I hit it running QNX as a guest hypervisor and as a guest on AmpereOne,
where the guest stalls on a timer interrupt that never clears. Ampere
is on Cc. I would welcome their review or a Tested-by, and I will
adjust if they prefer a different approach.

Thanks,
Haseeb
