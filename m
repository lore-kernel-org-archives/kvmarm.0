Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025743;
	b=q2VgfFHjYLDiNAOnpLO2VTYn0iKVj1+2SW3TRXQyeRIRaPmLWt0V8+jsLZOgPBAKjMp/
	 QNi+kEwLEFivR3TRqU2OoEhbEcoJg0dtGEIe2PFiSpriILzFjLorZ/5GdIP5X2rF/QPgl
	 BFcWYBQAxCouaWEeLpOKe3CS0lG1z1gPMyfLhEWSv3bQXjx5WhQxOBi90aKtmcOqxZoA3
	 lHJfLQjL82rQDBfxhAU0m/J+IzKmFNklJLLmKrWjuheEmL3Pwcq5gQwxbGop+P2zGEkHx
	 Kidzlb0bctkQwOUy4yCJdp7N2uwndyG9fYGCLzwEVbPFbBp1DDJOLgJuL4nMEL5valw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
	b=O8aF5iBYyOFTrwEj4GxjIzH33YmTNTPTDjv/4NLf7HknE/hNnDNfyUctlD4SjLoA9NLt
	 gJVFnpuRWa67sHC7YCsb1AwNWKK0lYNbV073aNVQWVQAO8zIe3pVrnKNjaMU6dDLMCarl
	 0lKKUqWQqMFf7ZR+Q3ckqn5Hw4vcprWZbvWcaKac35jAQ6PiXoAlDpmEdQEm7Y/YfZMK0
	 qLzretNnrEhE46ZWOg6CGKWkARFIyiyctO6chaI6XnApq6I0Owt+Gnkm9S9Z3CPbgnhTV
	 0Xok9KdnMqU4OhOFKBSqsW59cLUadJhE7i40jspEPd3JPthqG5uYFOyMgsUGNuY57Lg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IsQQ93LA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A3B2606A6B9
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 08:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A3B2606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IsQQ93LA
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so53506e87.1
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 00:02:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025740; cv=none;
        d=google.com; s=arc-20260327;
        b=sBt0lBtOkrwLW8fQkXLLtpnsXWWKNYeNzdUCmDYuIKFh9qsjGyz2Y/M124AApTNvjB
         hvCrw0YAQzIEPl6UrW+9FShaOgGj13cpw6TvWLEns9OkBtn19v60wp/ZE1zSwyiWVgug
         PLpzUApUzfOWOYLI6QYa9FxJ4CzFSHJ7HYtBTsWq7HMiZnBrmljVzi06GuoFvAjiHN87
         BhCULmzL/JIh2dT8LvakwkvopsRZZfUqFaccBsYlpHuCjBF+U69Tz01zEcXcVpQekIB5
         L/i1Z8vIY9zHhFJhVV4fYtxvTuvw+cZS7DIlQwW6wU9beqPWQf67uqZSIPsaCS9iPO9C
         mRGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
        fh=nYPCki4I5IjVhVcKh4apC6KUA5LdjI2kY3Brog30pWc=;
        b=cm2QqrLw/so5uNSTWhzZ+ZP0X+Uc9A8t2D6Im1xrAn543o5qRa9/wfCVpSpWzQzQ09
         aeYcoMqMPPYSTV2gVBD/oEAZet+aigATk78GwBntP8C5d1FC0Rfn2F+KtEaJ+/xLkGJA
         HY2YP/dc7hKmDTUG6TUAREsiSBL++FeoLt2P8V+OUzWC3OnwXTpj5q7XtChfnVhbgEkM
         8i42BYGcV4eoWjvxXmwxomY1BgKSuIJ+UihVTUuyxBcsyt72pNW0i1+cZwz7NjgKvwGH
         Q5+KTxoTsfNQQ2xgsIK5/W3kmEriX4hlRQRccA4VbBEQDaeSYwnfF2rQ4dJB6MGFLDwS
         /hUQ==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796025740; x=1796630540; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
        b=IsQQ93LAZuICPBNc6JjtwxacAfDfSe0GtjeHK1yHLB7Oqw1bVYDZp4Asmkd0DB1U7C
         gjw3+goQRe6zUYiUNjkawsKagkRSNle2D14W3fxHW5aXAgKioDBiqlBFgUalAd4WYe3R
         XHXJo4S/B2c7gk6/KH+5N4BowMW2AAjm7787140tt+dYD6pJncBphwZUxRtmDC5ZirB4
         dS1JbqUvW4lJxbzy5xlgRUjJ4JGzFt1CD58cvU5KTgN+loHt4CJuvklovlEPLrtmPmex
         MfTmhTmo/fgbxBqL+XHDnyqn2z17JsNOiqDyjss3aPzMCr8hFZW1bU7VcbSyXWDjI4mj
         sGFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025740; x=1796630540;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rDxj1UgvRC0L/LWI8UJdaFZdtcdpymC1BxlqYNBa6GE=;
        b=anpKrxGqP1A6Bh3F1K3mAoNuWDYx0KOPHfvIzdD2q3nK23125Wlc7h7DQUik6Uuk0X
         0Dk/yYvVXJT4f45YyicvqQKdzowM368SWSqQj5Nm1nhre4uka5kODffr1/rFBHgI+XKb
         X6xvdiDMYvuUY8OLh9HueJZo04V8ElDsRhp1Wm0iIcATPy0QyO6QG2Kj2EMf9+Wm8kDE
         rosy8OZJrIU/GdVjTuxIgIa2/IGTWMjR+Q5Epd4SEmQUP7QUKPelYy4NzB2zAobSUxkw
         +RHdaS/F8eZuToN8bwT+JUCri1gOVy7+giqW/f9mNVwEEeuuFDvS3wa6DFs3MEulZJxr
         fAAQ==
X-Forwarded-Encrypted: i=1; AL+hErFGzVc1aWvZNZ7rF4awh9bmdITKOvtb4bMSa7YuB4dFdwadtD9ynLIywJnIaHY5tQtP5zrIVvU=@lists.linux.dev
X-Gm-Message-State: APuU4Z+R8YrD7h1hCKFNvARycC4Lon63IF1kQJHcM+PfE9nvj/vS/rbF
	LnF5H3v63meck89dEe0hDJfZauEu3OiA0ciZOeVys3UjrdHVWJwCd/BP7acC1FgMrri0nkHgOrc
	LkUUcDwpc1IWaJW8yLNfRd6SuE1nt3fHeosGB9LymVgsIE5S5cLM68KzJAww=
X-Gm-Gg: AZFdTZfzXH21hTF0pw+zjN8LJTXMSnk8SkKpkljPx/LR8ktV+d+loNOc6Wv7VcEj066
	UjRkv/mYmTrt1m+F46JK4SjmXr/KIQd/64tNPiDIz38k6GzvA5xJz0TzdotXkdJQ5g/OI6N/LtP
	+px1PRjxthYeC/U4znMT8md0zSYC0HagqD1o/jWn1zcDx0LkxcHY1nvmb7gRvEACtsV9zF3XfWd
	OFBzIAh8xqDEn1dInEcayOCx//4AMTNdn62mr7KbqylUGgJ7QB/xqTnBbIju/Je0MG03NWBNKKO
	1BRQL1NtNdZILkvUeZv24Uycc80wEcghxnHuX4+Dj7i/CXMJcX8SXgA9eRytE+fe/rM8UD5HmLy
	f0VifoTx4++F7zSXYcFD6VHw/YxwOXZyX8Ib1xOE9nIuvKb3Z9Wk1XbVjyINa2N06EiBJnxid8u
	ZMmsOMhE+Ym4wM7saUXso4Op1drGpQ1fKvup1ZRxdA+Vw2+64=
X-Received: by 2002:a05:6512:1250:b0:5c1:4cd1:131e with SMTP id
 2adb3069b0e04-5c21a261fbamr990505e87.11.1796025738504; Mon, 30 Nov 2026
 00:02:18 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261123104233.95710-1-steven.price@arm.com> <20261123104233.95710-3-steven.price@arm.com>
In-Reply-To: <20261123104233.95710-3-steven.price@arm.com>
From: Fuad Tabba <tabba@google.com>
Date: Mon, 30 Nov 2026 08:01:42 +0000
X-Gm-Features: Aa3M54p6RROCOeZwhFYjmbz84v47I-Ua8_3-ZFyMvRi_divT3TUxV6AhRjLMNsE
Message-ID: <CA+EHjTyUYSbzXu2bZKyWxgkrLwh+Pq+wL0MVgQvoSPcHSTRLFQ@mail.gmail.com>
Subject: Re: [PATCH v4 02/11] KVM: arm64: CCA: Introduce Realms
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, James Morse <james.morse@arm.com>, 
	Oliver Upton <oliver.upton@linux.dev>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"

Hi Suzuki,

On Mon, 23 Nov 2026 10:42:22 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> Introduce the Realm VM flavor and per-VM state tracking. Realm and
> protected pKVM states are mutually exclusive, so share their storage
> in kvm_arch. Adjust the protected VM helpers for the new flavor.

nit: this patch no longer changes the helpers, only their pKVM callers
in arm.c, etc...

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
