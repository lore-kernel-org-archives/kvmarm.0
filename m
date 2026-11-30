Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054950;
	b=nbEBWrFXCxGOAbibhnlN9nWiIrMCHXZU3DZZYtsO47dbU2aCERSHk9e8Oci+L2eChXxd
	 GohrE7YXALs+6iZU62QtaaQUcPLGhVvyAHwAVLz0eZVFbWvgaZY0/J10BoQA2RNXxZjx3
	 RObgi0uCRxM/T8o4AlFJFc1pRlxi5L7if1wFxHg+KXbIGZV3zbfBik1iXbE5P1iKVGUDp
	 OytBIxFaiQaalLlhwNc6n51gfNDOUmDED2Jx6JOGmHi1hobPO0t5QYT8KcIggv8p6clKQ
	 xF3fC64kcLXlcGGMgb3DIWplboc8qJdDRJZUWJQ05w4e7O3PPIPqheALNntrj4GmIXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ng7JKT+d7LhusyfuKZG7g7vIxpAUFYCcvWTENnG9jvA=;
	b=yag9tf6F/BEpOONR6k7K4bPobsH1h3xq6af6HrDGvUwFJqlu/SKUhokDe7zg+as+B+pj
	 yaBVsPeqzdK2ghgyW/XF//CF2vcr1Abu12eEEuD5/XIz+GyOgsgF+8idZOdU1Luow+4t6
	 JuhaBtKhvOZG0LmnYrCH2yZR209NAeQ++Om4OsTJwvHhN2hFmd/bPVKDMN+4X/17pLTDT
	 Z+gnA9zpV1sYFPFyClfYnSZgdL56g5EUetFEEOqiFHL5hJ9r3AcEDZ/mSDSqSbnmkI7O8
	 KEWvemGOdVI6EWBnM6WwHfnXt5h/vfFcooNXk0gg52MJdgWJFKah5twqT4wzPDq8f4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AWYiQOMp;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60C65606A327
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 16:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60C65606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AWYiQOMp
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c50657eaef0so894242166b.3
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 08:09:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054948; x=1796659748; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ng7JKT+d7LhusyfuKZG7g7vIxpAUFYCcvWTENnG9jvA=;
        b=AWYiQOMpuCSp+4fzZPYA/nFFfTD7JiYZOT1n7z4vMQ5dOAQWA21vijZ4B+NcH3bI1O
         2HtgQxcruEGuoewds7YdlklDlNozaRXMPRURRN4YQXZqc0Bbofm1NtRTRol7KlyZPqvv
         QuK1Zw8gIKW5ZxmBpzyyEI2+o6LTU6PcC1VcXWFDCY3W30paBIHUK3cepeVHdfqVkxZ6
         3W1Las4wsY/gPSDbtLu15mxnqyle6UGSYuQkwu7aKaaaQc8smJMj/2FtZK4r5IE75D3S
         7K8vEKrNgRJMZw2Mv49hb16lkkEwP60AEa4J2A2Z2H6bAeFBAmLtRxH9KkXOuStxHKwO
         7Bpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054948; x=1796659748;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ng7JKT+d7LhusyfuKZG7g7vIxpAUFYCcvWTENnG9jvA=;
        b=LndBsfuHT5IIt7QsO1B7TiGwHjdIxQUK9gCR1hP61ubzSZ771jvEAB9qRl8TqJw74y
         GlMS5VUKJwjrFYhf6lEhNyImRIjtBRDEWzVU4RSc17ABj3ea7w8wDCHMv86MWZUXRHFI
         /h2jcqOkNONUtKVPmGJr9Q9Okyc5glf8RYABTTgi+8R0jhPHrC6iG7Wo2yy1oHVkjkjr
         0dCy2qVwdfSuq63tHCb4/Urlqb0z4H+PMFlTa6EZVivVRKRgh5jSwl2jeOAlGolNcUEF
         0OWprsS35IG/+NH63Mse5Yfkw9Ry/nMy0tWtdeYsPaqRLntKae/Tnj5iFJN/+spaNsfb
         eGTw==
X-Forwarded-Encrypted: i=1; AL+hErEQpHJjz7o+4dXO3y2oxkE+LzJnRvqWUOyTi2Q3oZYjaEmBp961DPGT4qoQ+h2Sq+wMZiJJUyA=@lists.linux.dev
X-Gm-Message-State: APuU4Z9J3eEVMRE+LxNHHVNlkmG0h4zcGxDanyY8PJxSGJwrVoETFv9T
	MjAXgdW3U+ermH+i437q5j7dpjXuxTnSacceuYdyiUAEZmD/PT4aMzKn04vU0pywrCfpbNzY09w
	Xvp9CMx77IsDVHh9eog==
X-Received: from ejzr19.prod.google.com ([2002:a17:906:c293:b0:c3f:8199:7182])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:17c9:b0:c46:7ec3:fde7 with SMTP id a640c23a62f3a-c513a8920damr2165728166b.31.1796054947137;
 Mon, 30 Nov 2026 08:09:07 -0800 (PST)
Date: Mon, 30 Nov 2026 16:09:06 +0000
In-Reply-To: <2vxzh5h3wjv8.fsf@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-8-tarunsahu@google.com>
 <2vxzh5h3wjv8.fsf@kernel.org>
Message-ID: <9huzpkvmmhct.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 07/19] kho: vmalloc: Add the feature header
From: tarunsahu@google.com
To: Pratyush Yadav <pratyush@kernel.org>
Cc: Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, robin.murphy@arm.com, 
	maz@kernel.org, will@kernel.org, David Matlack <dmatlack@google.com>, 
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

> On Tue, Nov 10 2026, Tarun Sahu wrote:
>
>> Register struct kho_vmalloc with the KHO serialization feature header
>> mechanism to allow future additive fields or feature extensions without
>> breaking live update ABI compatibility.
>>
>> Add DECLARE_KHO_SER(kho_vmalloc, 16, 0, 0) to register the 16-byte
>> structure with 0 required and 0 optional features. Update function
>> prototypes in include/linux/kexec_handover.h to take
>> DECLARE_KHO_SER_HDR(kho_vmalloc, *fhdr) parameters, documenting which
>> registered structure the feature header belongs to while enforcing
>> compile-time type verification.
>>
>> In kho_preserve_vmalloc(), initialize the feature header with
>> kho_ser_init() and access the payload fields via kho_ser_payload().
>> In kho_restore_vmalloc(), validate incoming required features with
>> kho_ser_validate() and access payload fields via kho_ser_payload().
>> In kho_unpreserve_vmalloc(), access payload fields via kho_ser_payload().
>> The chunk page format and traversal remain unchanged.
>>
>> Update memfd_luo and test_kho to pass typed feature header pointers
>> and use kho_ser_size() for allocation sizing.
>>
>> Signed-off-by: Tarun Sahu <tarunsahu@google.com>
> [...]
>> diff --git a/include/linux/kho/abi/memfd.h b/include/linux/kho/abi/memfd.h
>> index 7b49dd6d7e2a..b0597c438973 100644
>> --- a/include/linux/kho/abi/memfd.h
>> +++ b/include/linux/kho/abi/memfd.h
>> @@ -80,9 +80,9 @@ static_assert(!IS_ENABLED(CONFIG_64BIT) ||
>>   * @seals:     The seals present on the memfd. The seals are uABI so it is safe
>>   *             to directly use them in the ABI.
>>   * @flags:     Flags for the file. Unused flag bits must be set to 0.
>> - * @nr_folios: Number of folios in the folios array.
>> - * @folios:    Pointer to KHO vmalloc descriptor for the array of
>> - *             struct memfd_luo_folio_ser.
>> + * @nr_folios:   Number of folios in the folios array.
>> + * @folios_fhdr: Pointer to KHO vmalloc descriptor for the array of
>> + *               struct memfd_luo_folio_ser.
>>   */
>>  struct memfd_luo_ser {
>>  	u64 pos;
>> @@ -90,7 +90,7 @@ struct memfd_luo_ser {
>>  	u32 seals;
>>  	u32 flags;
>>  	u64 nr_folios;
>> -	DECLARE_KHOSER_PTR(folios, struct kho_vmalloc *);
>> +	DECLARE_KHOSER_PTR(folios_fhdr, DECLARE_KHO_SER_HDR(kho_vmalloc, *));
>
> This doesn't _only_ point to the feature header. It points to the
> vmalloc buffer of of folios, conceptually. So it should be called
> "folios". Reading folios_fhdr everywhere is super confusing and hard to
> read. Users of KHO vmalloc should be pointing to the KHO malloc
> serialization structure, not to its headers or so on.
>
> The feature header is an implementation detail of kho_vmalloc (same for
> others). It should not be visible to its callers.


Sounds good to me.
>
>>  };
>>  
>>  static_assert(sizeof(struct memfd_luo_ser) == 40);
>> diff --git a/kernel/liveupdate/kexec_handover.c b/kernel/liveupdate/kexec_handover.c
>> index 641a3b4c88fb..6e428df717cc 100644
>> --- a/kernel/liveupdate/kexec_handover.c
>> +++ b/kernel/liveupdate/kexec_handover.c
>> @@ -1378,20 +1378,20 @@ static void kho_vmalloc_unpreserve_chunk(struct kho_vmalloc_chunk *chunk,
>>  /**
>>   * kho_preserve_vmalloc - preserve memory allocated with vmalloc() across kexec
>>   * @ptr: pointer to the area in vmalloc address space
>> - * @preservation: placeholder for preservation metadata
>> + * @fhdr:         placeholder for preservation metadata
>>   *
>>   * Instructs KHO to preserve the area in vmalloc address space at @ptr. The
>>   * physical pages mapped at @ptr will be preserved and on successful return
>> - * @preservation will hold the physical address of a structure that describes
>> - * the preservation.
>> + * @fhdr will hold the preservation metadata.
>>   *
>>   * NOTE: The memory allocated with vmalloc_node() variants cannot be reliably
>>   * restored on the same node
>>   *
>>   * Return: 0 on success, error code on failure
>>   */
>> -int kho_preserve_vmalloc(void *ptr, struct kho_vmalloc *preservation)
>> +int kho_preserve_vmalloc(void *ptr, DECLARE_KHO_SER_HDR(kho_vmalloc, *fhdr))
>>  {
>> +	struct kho_vmalloc *vmalloc_ser;
>>  	struct kho_vmalloc_chunk *chunk;
>>  	struct vm_struct *vm = find_vm_area(ptr);
>>  	unsigned int order, flags, nr_contig_pages;
>> @@ -1404,13 +1404,18 @@ int kho_preserve_vmalloc(void *ptr, struct kho_vmalloc *preservation)
>>  	if (vm->flags & ~KHO_VMALLOC_SUPPORTED_FLAGS)
>>  		return -EOPNOTSUPP;
>>  
>> +	kho_ser_init(fhdr, kho_vmalloc);
>> +
>> +	vmalloc_ser = kho_ser_payload(fhdr, kho_vmalloc);
>> +
>>  	flags = vmalloc_flags_to_kho(vm->flags);
>>  	order = get_vm_area_page_order(vm);
>> +	vmalloc_ser->order = order;
>
> Nit: Why is this moving around? Seems like a stray change.
>
> Also, renaming preservation to vmalloc_ser adds a lot of noise to your
> diff. Perhaps keep it as-is for now?

I tried to make it clear that each structure is serialized individually.
like every *_ser comes with a hdr.

>>  
>>  	chunk = new_vmalloc_chunk(NULL);
>>  	if (!chunk)
>>  		return -ENOMEM;
>> -	KHOSER_STORE_PTR(preservation->first, chunk);
>> +	KHOSER_STORE_PTR(vmalloc_ser->first, chunk);
>>  
>>  	nr_contig_pages = (1 << order);
>>  	for (int i = 0; i < vm->nr_pages; i += nr_contig_pages) {
> [...]
>
> -- 
> Regards,
> Pratyush Yadav
