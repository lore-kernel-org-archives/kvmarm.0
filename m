Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200373;
	b=5kTxe64mVEOYrdxWLMlHeg0Hkky+3nXcGdMyP/tpCvfV9nf/R/ClQOrVWcF6BwSFdziZ
	 blc60uvIzK3TisjI1n/d4fcKVouxrZcyd4IkVOvwE5qkVhso67z0TJLEVDmIC1ygxG/8K
	 wGojcXfKvrjzyKR6kMNJRdrculAkGMzTtVucVlO36biQzN/IDImj3RmC/FtoTOk/nXZrn
	 dTspDx5r5cd8cNCKMwRbHUf+EHqYo6MB/MBE1fYCKj8njEfYuw1np1BwKeM3WmkcOzI13
	 +vandtTB4q+dnAQIBIaBRZ6dY5sU07LMwNFUf6UMHLs+rYTZDFe37q9MCNzK4I0sveA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=kpsSYU0K8zEDXvoeBsIeQZieWyIbBMD35jFmVCJ9P6w=;
	b=A/515XXuvL3mBSBksayAqbPaWdySlBIw1aUtqtM6onzKH+Knone584EKlrga5SQoo5q5
	 shP0xRZAfQ8s6L8IuP5US4O6DyoxocxcObymnK8d4NlI/Kjs0yeBZQpR4+OTcudOdz6Qu
	 YzpdzfbPmX9mcKHoUK5RhFXy0tCCef4qh67VccpLRlD4XtPC24FAdL7/swN99or3yAZn/
	 QawLGwdF6Mgd86ntr4n92Z/Gv4Y4Sr9SoCw34wHGGx0kP6G5kM8vwgvF2BxK4E/eFapNj
	 GXzY+7hdaSowns1OT3G1OXLqxquSv/YlF4HaUpoVcPtFHdapp4llpGSmYT/PK3U64oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UwT0o7ni;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA0A4606A325
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 08:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA0A4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UwT0o7ni
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c50715e8328so923684766b.0
        for <kvmarm@lists.linux.dev>; Wed, 02 Dec 2026 00:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796200371; x=1796805171; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kpsSYU0K8zEDXvoeBsIeQZieWyIbBMD35jFmVCJ9P6w=;
        b=UwT0o7niKzlO9+SCWZVPgh1PT1MilKTBfhdyj0WQta/TYhxeuaLfrCT2xTbHinSdIK
         ZP+2CuoMmye2usMZ8l0ty3etxwZHd/D8aS9fPWpltAks0VGMd+GDvgiJY3LG9pqX62Fp
         AWAcH0ZPH5iSinRGX7t4bv/Jc0h3ODtzMeCzBmzohpBNhBooKPxQayMpdX7IkhRD+hMC
         WkbohAw+Ha4avDY+xJ4AcsMQQNpSDAt8Ce0M4clkqo+/i3WV6mSdIbPB6uXo5VcF5Y+m
         JG+l+s2+hWwLkgRrXwKIeVV9y7b2z6nm8jp9/Ih/YoRgn7eUbmZmCsvVdYPuk94pn+/6
         UaDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796200371; x=1796805171;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kpsSYU0K8zEDXvoeBsIeQZieWyIbBMD35jFmVCJ9P6w=;
        b=yf9P8NAfV0gkZH8sTd0uuP/xJ2MDlDBfH61WczgFdr1A7Tx5IfIo4ayb+Nl01kGjNT
         40Sm/XbMl85iEeTzEsyOpPWHyJFkgFxmVWpI8/vF/MDo739FdV5PtzV0/uBplzct0u6j
         wjpAQl70PAIqg44vy6PUYAyUk2NBX5DGiqbKaOwl//68GTPIhQAodr3c1zHkkb6p3NXb
         JlyAkIxGX+tox09SwyOlHZEAPqkNbGQDwC4h2LxCWOG1LKFUFNflz1wdfRQN9HhaO965
         fmiHXTE2lZr/zY12Xsn3LS1Qj3VLAMBVokb/9Qr7oUhDcAsheEeYe+W4TpkH/OAwc/6K
         VjDw==
X-Forwarded-Encrypted: i=1; AL+hErEMZ3kiiAoWLpwkTev4LnkN6ob00b6WhtC0C5RLLn9MMOzfHi/RbcOYcy6S62Wa6oQkUagPIeA=@lists.linux.dev
X-Gm-Message-State: APuU4Z/V8YeRBSz2TgMUuf1XbF5OIM/0ri+JWXrCVEgFO0oGanpu/JI9
	yLMZAf01EJ/6HOF4R6fRyVrrfQhgAQZOxOFGS5+k4p+MFjlpes8+3l28ODTcsoYRVcounTM9gTU
	/T3onjiTd3ODvKOIRPQ==
X-Received: from ejq13-n2.prod.google.com ([2002:a17:906:418d:20b0:c50:db6d:bc64])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:6ea8:b0:c51:3bde:bfd0 with SMTP id a640c23a62f3a-c513bdec070mr3323425266b.47.1796200370925;
 Wed, 02 Dec 2026 00:32:50 -0800 (PST)
Date: Wed, 02 Dec 2026 08:32:50 +0000
In-Reply-To: <2vxzcxrrwjsv.fsf@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-9-tarunsahu@google.com>
 <DMRP21FATCC0.ARAURXWV85JP@google.com> <9huzse13pxhq.fsf@tarunix.c.googlers.com>
 <2vxzcxrrwjsv.fsf@kernel.org>
Message-ID: <9huzse0g3wwd.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 08/19] kho: block: Add the feature header to blocks
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: David Matlack <dmatlack@google.com>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, loganodell@google.com, 
	arnd@arndb.de, dwmw2@infradead.org, baolu.lu@linux.intel.com, 
	Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, alex@shazbot.org, 
	gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	skhawaja@google.com, sagis@google.com, linux-arch@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Pratyush Yadav <pratyush@kernel.org> writes:

> On Sat, Nov 14 2026, tarunsahu@google.com wrote:
>
>> "David Matlack" <dmatlack@google.com> writes:
>>
>>> On Tue Nov 10, 2026 at 5:01 AM UTC, Tarun Sahu wrote:
>>>> Precede struct kho_block_header_ser with struct kho_ser_hdr using
>>>> DECLARE_KHO_SER. Each block in a block set starts with struct
>>>> kho_ser_hdr followed by struct kho_block_header_ser. Serialized entries
>>>> start immediately after the header payload at offset fhdr->size.
>>>
>>> This adds a feature header to every block in the set, but the layout it
>>> describes is a property of the whole set: all blocks are written by the
>>> same kernel with the same header.
>>>
>>> Blocks are only ever added and removed at the tail, so the head block
>>> is stable for the lifetime of the set. I'd put a single set-wide
>>> header in the first block only, e.g. a struct kho_block_set_ser with
>>> its own feature header, and keep the per-block header to next and
>>> count.
>>>
>>> entry_size (added in patch 2) is another set-wide property that belongs
>>> there. All blocks in a set have the same entry size, so recording it in
>>> every block is redundant, and restore has to check that the copies
>>> agree.
>>>
>>
>> Yes, adding a ser_hdr to each block_header is unnecessary and also cause
>> 8 bytes to get added to every block. This can be solved like you said by
>> adding it only to the first block. But this will make number of entries
>> in block[0] to be less than blocks 1..N. I am not sure if that is
>> acceptable but if it can be then we can avoid adding ser_hdr to each
>> block. Same for entry_size which can be moved to the first block only
>> like you suggested part of struct kho_block_set_ser.
>
> I think it is simpler to do as kho_vmalloc does and just have a separate
> out-of-band structure to hold all the metadata.


Right, I will implement this in v5. Thanks
>
> [...]
>
> -- 
> Regards,
> Pratyush Yadav
