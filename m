Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796322845;
	b=AS/ljnay8njf9FwPmo364w1ONrWpMNcAOV3aKywz5benLCMu30BSJs5cvvEP28045IhJ
	 c5GGaj4RXwBuF5fWA7j5L9pZ39W1rcgD7WMGAN63eq+0coPtQ09RmgszX7flwBv2cE6m2
	 J1XFIcVW7+195lodE3AtnlVToDf0UTl5Z9jk/HRvUUIOA9lD4Uy7pLpk7OYOGxVAiM4fz
	 vqWncsZcisAAUBQl7FJsaIWb5hdppVEsPg/ZGtd20vVhxRYgVPtVdmpvaPlqPhiVIUJ9X
	 TYrNT7Z66qj1c+zQSSP5XMSujM+RcD/cfb/giVWpH5BNtHvkoWwNSVkOcRjwn4EYB/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796322845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
	b=t8/+0Vh7eUc0U5x+3QZUWGAu05PtvXDvLdj5M8xo11QlId/SkiHziXApRJIRZQ77F3r2
	 zwUlJyWEbIjic8rx+9Tv1V4c61m0iFLBQu8ssrt9jra0tiZQA1joIaiWMOJU3d4bjL6t/
	 o2YwBtC8IIR8eVJpeYIiZ3zGZ3ZHO9DbNyMTABfYCjEPafM3q6M3Xx8Opl3ioqOM3Bk/3
	 +g3PMLHdhXbwkFumB9Ga7TSbNIktbEuLIHRwg3RjGLbv726tkEVGVi6Qh4N4rpFDrul4c
	 vqWta8/1s0ND3Dd3CVqsMTm4kYY+CIPi9XimTrlKP55CfFGWzp0IIY4lAedO/robNEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZqEeHggf;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DEE5606A32D
	for <kvmarm@lists.linux.dev>; Thu,  3 Dec 2026 18:34:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DEE5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ZqEeHggf
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71be335b7dfso39986eaf.2
        for <kvmarm@lists.linux.dev>; Thu, 03 Dec 2026 10:34:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796322844; x=1796927644; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
        b=ZqEeHggfqd26zKD6HcZAfwCYlaCODy5ff9HttyXH/7K1738msusu8v15C60Y1ipjDj
         3bNI+zczUz6zGat4L6Wt6qpZeUs8D5uL5p7UNmSaPq4rkOA8IU1rxOwLzL7tKBpeWZ2B
         VEme2UcbVK2Bxkzi8y+QfhFkx+QLtrUuCOwMquvDFhPp1H4bkjP6gDilQjKhuyTXDRF0
         +B/S5mfM+eQEBV+u8zpta0wkHRV62tZ6I5f2jDDFD4Ie5fGQu7WsoeYJqtIo4WB+UvWS
         bcwQ7y+ViKs64WhrCHXVMd6cQ1WjRZ4kQDwk9uTaRrvUbj+uonui5DGKPEIKBWjewfw0
         iKEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796322844; x=1796927644;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WbAIoq6nZSZDvaDa0TWVkBHqzdt693kkjMOgHVaGBY=;
        b=cvtYFwwgDryhthRY/XKvUmpAX0DtuSYP/x6jiT7ho4aDrE253/jxbaaa7McTM317fo
         jJk+tYImVRsDS6l2G4k2um2PGKJy3AVdgEIbsrR8j8X57h3kHJL87mtSUCQFNbJaQAjt
         54gHtYeDEcNQuZm1f+2S0oIPMXs8mVH1alEopSD3EKLN+PlZMLzDvhCVQUTRCYBejC31
         15RnVj6jA58s+3BC8WAO4U+bAesKZ24s7rcClQdMm7Zka3ogT7C0k6ZbILyAp3hKwJvi
         vXbMN0EXiTVkQ2QWTpKEwUEVzccX1qO3v1vnE+W2FYJt/x72Wu6/HnKBXSBp5Vi6IlCU
         EfKQ==
X-Forwarded-Encrypted: i=1; AL+hErHt+WoqTBCfz+T6JpxNodfGR+GbBvophdecSQxIbaMiwTfKnsLXuW+nYkWdPlavLAWCXwOQAwA=@lists.linux.dev
X-Gm-Message-State: APuU4Z/PWAwpeqh6r/QwC6/mwT4PnYt26DboCgWWPYC23JE5V9nMkBcd
	TJg8Bywo4TW2MNagNXkBj2jB20xQIOUu9fi2T5fBmpqIw1sRLTTEBzwgmRJVVFeD3gRuJtY+wPQ
	Yfs/RNl7hKnhLaceKHJI5We0p2g==
X-Received: from ioop20.prod.google.com ([2002:a05:6602:2594:b0:9e9:db36:fd4])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:55da:10b0:71a:f794:49c2 with SMTP id 006d021491bc7-71b39501d54mr26992739eaf.55.1796322843995;
 Thu, 03 Dec 2026 10:34:03 -0800 (PST)
Date: Thu,  3 Dec 2026 18:34:03 +0000
In-Reply-To: <aw9rQfH3OEoPPKMg@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261119185215.632334-1-coltonlewis@google.com>
 <20261119185215.632334-13-coltonlewis@google.com> <aw9rQfH3OEoPPKMg@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261203183403.2143499-1-coltonlewis@google.com>
Subject: Re: [PATCH v10 12/33] KVM: arm64: Set up FGT for Partitioned PMU
From: Colton Lewis <coltonlewis@google.com>
To: Oliver Upton <oupton@kernel.org>
Cc: Colton Lewis <coltonlewis@google.com>, Marc Zyngier <maz@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Mark Rutland <mark.rutland@arm.com>, Peter Zijlstra <peterz@infradead.org>, 
	Ingo Molnar <mingo@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Russell King <linux@armlinux.org.uk>, Jonathan Corbet <corbet@lwn.net>, 
	Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	Shuah Khan <skhan@linuxfoundation.org>, James Clark <james.clark@linaro.org>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Mingwei Zhang <mizhang@google.com>, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, kvm@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Oliver Upton <oupton@kernel.org> writes:

> On Thu, Nov 19, 2026 at 06:51:54PM +0000, Colton Lewis wrote:
>> +		*vcpu_fgt(vcpu, HDFGRTR_EL2) |= set & ~hdfgrtr_masks.res0;
>
> There's no reason to use the RES0 mask. If one of the FGT bits you set
> depends on a feature that's not present in hardware then it's up to
> *hardware* to ignore the value.

Good point. I'll drop that masking here.
