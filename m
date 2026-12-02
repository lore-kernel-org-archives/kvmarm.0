Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244190;
	b=LE7Hh/TKJV/JA98nDFVHbIJHpk0xeuyoAF+KU7P43gSoQYmDcu6+CQbTpCSH+ewErufv
	 kiztz25tdhHD24XlpcQsi/1CGw6VdxcXcp26vvH0upuKVmZED10t/FyGM/8EsLjw5gUW/
	 go3yuN6agzHXTwpC7lpvZVOAJhv9TJ9PbnouieYli4jJ71OP46NdGYuv50gAQupAOWaIT
	 T2uzf7UIww4Oadzil+IIheTdYwyWCXSZSOYz78eogkbXdEKKqgubFBqLl/hx9IE/IVHO4
	 ebZeF9n2Y9vOzyhRTkFcmTr0QTlVVc8O0FVxpz5PCpX0tlJy91vwpl5SpQ9yVDLm+Kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244190;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
	b=z45YaiHmwnkFKdBilONxRbSwEHR8udlHFzqusmA34SU/9ynVmSgkBPJg5QKcXfXFN740
	 pxi0JMAFjOArpoQDEPe0gGX6nWN0DSyzINu3MCVpjQrwZzhUF3XC0GCRapmatqVL5uhAh
	 NUvk74Y8HoARnW4gOYPdneQnwS6lsLU2MFfKq2+SZE3EawxbxzeRu+pt5Oqc0oYzyCz5D
	 8076d0vGjUfnADxzcSHyhUaFN2ni3lZd4CSvvKj3vd/t6QLFYTUytUzS+VM6rFQoHrMn5
	 iiD7bbVNd6ZBw7ec0zctUUX1o63g60I8eeLC+7DfHG+m6GzQIM95LQlMsSOMGtRGZCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pZkVxXZ8;
	arc=none smtp.remote-ip=209.85.208.71
Received: from mail-ed1-f71.google.com (mail-ed1-f71.google.com [209.85.208.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F37E606A330
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 20:43:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F37E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=pZkVxXZ8
Received: by mail-ed1-f71.google.com with SMTP id 4fb4d7f45d1cf-6b85c9f9af9so1290017a12.0
        for <kvmarm@lists.linux.dev>; Wed, 02 Dec 2026 12:43:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796244189; x=1796848989; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
        b=pZkVxXZ80ShShmvDP8eZ1ZeMUcmO+7ibX+VNArWRDalYlHgy+ETaTARcB/JUoV0UcS
         ARjmO1QpK2/Sc2LWubCyjwL2hv/LvdO+U6EvXRWM+gbqAnYankhWKZh26SGAO1bcc+p0
         /kTZzASnQNsUaLhZuSlAfj3VvkkYc0YsPVLS9jWkwu5prnjfNWCQRrY+QDbe1kAW2oey
         +WW4rbW62xjqQCyPsRVdy3xHnDfCH1JUaJURwcBGkII6IVIa+qNNXz4cttRp4lLxPt3/
         U0z0wCPt1D2LpRvPyyi7KfMUZWEpTI6E9Pn+rGoqoMNoyGe8wZbdxa6VDyD4q590/JjW
         TqYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244189; x=1796848989;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QCC9O2ptNhRdDyCbjN9sXUsQ1+vsrkEmfu6nZ/hiGcc=;
        b=e8l9vxvgdITuowY5xVLl46A01GhFbKK5J9d6P2HpDSBkktKM2vgEnXzwuWa91xfUzI
         8jgpcY9Sgn5tlmg2sEm+QN+BIpxuDF8l9+C3n7QB3s+Sg3PklOSjBUPA0BJ1X15mbl8V
         ehpmpSgIW9qSauJh54aXJeV9fgIAnsyA65MOK/Bw6rFFTvT4s7Gfjq84lqP51uaqTKgn
         IFFFstIMb6pjwyhPLjZjFykULzClA0FLmaxx0gmT9KtA2OSJ+V57q6dv3O+iw26RZNE6
         hUsJRpGpDvvF1EzGaCSoU7ZCiqfOtz5dE+dpwe0qv8LsSvJ9bVmnjZXN1xuTMUkg4REL
         a5Dg==
X-Forwarded-Encrypted: i=1; AL+hErGTQr+x5N2XVx3JQnMEz8pt6+4ZCtUHUqyubsB5SQxaOASU/tc4/ytL4+ZlVolGC5Hec3oA2SQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z8SUzJR+h2cvc6rHRRPoDWuXOb3Fz6t8cK+FA7Qssp89qeacLxd
	gH6bkKpLknTIasCft28wWNuzaPLIQW5X4g8TGt17k0mB9PVupg7FDnbQZr18/XOomOTQAtXH3P4
	pFunUeKS5e2Y6NLYz8A==
X-Received: from edew5-n2.prod.google.com ([2002:a05:6402:a205:20b0:6b8:785c:1f3e])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6402:1950:b0:6bc:31f7:146a with SMTP id 4fb4d7f45d1cf-6bc31f71491mr5776591a12.26.1796244188486;
 Wed, 02 Dec 2026 12:43:08 -0800 (PST)
Date: Wed, 02 Dec 2026 20:43:07 +0000
In-Reply-To: <2vxz7bhrvrx1.fsf@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-6-tarunsahu@google.com>
 <2vxzo6bbwlqv.fsf@kernel.org> <9huzse0imhob.fsf@tarunix.c.googlers.com> <2vxz7bhrvrx1.fsf@kernel.org>
Message-ID: <9huzjylro1lw.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 05/19] kho: Add feature header for fine-grained ABI compatibility
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pratyush Yadav <pratyush@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	David Matlack <dmatlack@google.com>, Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, 
	loganodell@google.com, arnd@arndb.de, dwmw2@infradead.org, 
	baolu.lu@linux.intel.com, Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, 
	alex@shazbot.org, gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, kexec@lists.infradead.org, 
	kvm@vger.kernel.org, iommu@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, skhawaja@google.com, sagis@google.com, 
	linux-arch@vger.kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Pratyush Yadav <pratyush@kernel.org> writes:

> On Mon, Nov 30 2026, tarunsahu@google.com wrote:
>
>> Pratyush Yadav <pratyush@kernel.org> writes:
> [...]
>>>> +#define KHO_SER_NR_FLAGS(nr_required, nr_optional) \
>>>> +	DIV_ROUND_UP((__u32)(nr_required) + (__u32)(nr_optional), 64)
>>>
>>> That's not number of flags, that the number of bits in the bitmap.
>>> Reading KHO_SER_NR_FLAGS() would make me think this is just nr_required
>>> + nr_optional.
>>
>> I could think three name
>>
>> KHO_SER_FLAGS_SIZE
>> KHO_SER_FLAGS_LEN
>
> This one sounds the best to me.


Just to be sure, your choice is KHO_SER_FLAGS_LEN, right?

I will wait for others if there are no objections.

~Tarun
>
>> KHO_SER_FLAGS_WORDS
>>
>> which one is more clearer?
> [...]
>
> -- 
> Regards,
> Pratyush Yadav
