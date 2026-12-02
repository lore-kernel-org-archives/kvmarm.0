Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205648;
	b=tG+EzHYstkCAjOpfuYRrDKN1m1nZEc+pxYeL1TelpfOrCAttiyPW9qB+GmVHUiUGUC2p
	 cBgJ4NT77WBGGcQsfxTcAipw1k5x15CI/6Y/BVkryxvujEwctuwjBkgRTnt3++4DS8Yio
	 rvjHs+xd/IjoOpjAis3AIiJT+B7NVZc5grV8mKzYdlDHe4Dhvdi1Nj5CpRN0Q50TySN7r
	 LEdDdrivqCLWZJizwIylZ33V/q6VSROU2oWwWU9BLd1KhQCa96OtU6eejE2t7RjI1wOpb
	 2g85gKnG/80epqsU/cQ2PNsIJ2X9d6GMJiL6Ijvc471nm1dh4u3NeegCw80tSB0D6Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=72U8IwQG90LcjDLWJFDfQqzlREXg4vPSgzJSwrS5OnM=;
	b=XVXzH4uGpG3egI7AHEizkSz8EJQywhnQazkv/gVBmBrJ20VujOjKR81TIK5PM08oz2ca
	 x5n1IjTA1lo0m0N9wjeWis+riCjGzjCJhsIpkp5Rbe1nJm4JDU65hUYRPsVDx+X+rQmiw
	 uF8L3HihqkxqM6kQOWZ5AHBVOXeRoSyG1vAWFNHZXGzhx6JhHW/tgaLFqJeJJjwtCQXPm
	 DLZ+jOFpKLAhFbRDHHPv8VEiOaUMW5e7UHdA51vhDZWU2iuJGMMNVR+zcaAPxByUJNOZa
	 +9pvp/HrflZpZnh3mPZ7EG8zmQogSfaz2Q/6JkTSPb+X20kKMLvtHv7/nbtGHBs9juw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IgXA+bw0;
	arc=none smtp.remote-ip=209.85.218.72
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EE4606A335
	for <kvmarm@lists.linux.dev>; Wed,  2 Dec 2026 10:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EE4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=IgXA+bw0
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c50657eaef0so1082330766b.3
        for <kvmarm@lists.linux.dev>; Wed, 02 Dec 2026 02:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796205646; x=1796810446; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72U8IwQG90LcjDLWJFDfQqzlREXg4vPSgzJSwrS5OnM=;
        b=IgXA+bw0bQKR1/V8k5EQUGBK8ZdJNViauj12bYH7akJRB8NRE2AegFOhIhM61H4oHA
         mkciKsmjr6m85H/lZ+JGOu6DGzmpwu3HZX+dkUO9lkDnd+VmjBpeoJup5jC00fkdlxw+
         TlWD/Djj/EET7nQonbe1ltf8AVTVq90vMeVow4RIpV6Ihk7tPV/l0B4iHkOwflrDjPzf
         w44+UgVHEDvvWHg5auKWrilEiLiXn6JGKdX73RNGEli4udKDqq9Z5m4eeDtldbxKcITq
         pEF46th36d9rL0O2/ipOpxe66FZ9rGcr/xk5m5YTZQfyQnoXACiNo+adLUvy6q03mTlO
         7Z9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205646; x=1796810446;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=72U8IwQG90LcjDLWJFDfQqzlREXg4vPSgzJSwrS5OnM=;
        b=hpcRmTMbQnGvjxvbZo2Yu7AfPkmFWZg6LE5mt6tvRg1LJ1pZHCcEyVBQRuQmZ7jdXs
         0vF2R1LNKEP8fZELLLojE+zH7BCHYwRaqxPUhgV/qKBscLZQ+ehRhxI+lSzMFU+4w9RW
         VxX1czcP3YGSpS/zwuXkiA1tMpyym1KAypy1FGxmCpeX0D6levl/mq284ZX49PAgvHVA
         YBPDXpuJyGAJgbrjkDFiXIg9Gj/bc2GQO8c8mJ0fz7FNDiVTPv/tKppPTl/RTxHjMu6U
         DbH0pi/65FJ60uuhzNI/kJc4Fl2CoaEJpig7WX7UxxAmFTuiT6ahw7aEBHBelU7M0gv+
         GLnQ==
X-Forwarded-Encrypted: i=1; AL+hErHX5DCp7rSdcXshD4a1xjzuu3vNP+Def3CpklMbAMcc9sZ4cEagNJQoqalLyrWVOBQ1nBpunDQ=@lists.linux.dev
X-Gm-Message-State: APuU4Z8gNCz2l+YS3oIQiFbzw9jkoMfDwORNqld9pKPoaVkVRWfrY/Aj
	SG+7knIOuMn2TaVfHYmlWt6yhaFKVwEqjzwJFsPDIYTwX6bnGyVS//luzPYnccvN1pluI6ogCxN
	9nPMZk6rLhAKhKgzpuw==
X-Received: from ejde23.prod.google.com ([2002:a17:906:817:b0:c3f:cc01:4b71])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:906:17c9:b0:c46:7ec3:fde7 with SMTP id a640c23a62f3a-c513a8920damr2531560266b.31.1796205645960;
 Wed, 02 Dec 2026 02:00:45 -0800 (PST)
Date: Wed, 02 Dec 2026 10:00:45 +0000
In-Reply-To: <2vxz8q2fwhqj.fsf@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-19-tarunsahu@google.com>
 <2vxz8q2fwhqj.fsf@kernel.org>
Message-ID: <9huzpkvk3stu.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 18/19] mm: memfd_luo: Add feature header to struct memfd_luo_folio_ser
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
>> Precede each serialized folio entry in the preserved memfd folio array
>> with struct kho_ser_hdr via DECLARE_KHO_SER so future per-folio memfd
>> features can append fields to struct memfd_luo_folio_ser without breaking
>> compatibility between adjacent kernels.
>>
>> Allocate the preserved folio array using kho_ser_size(memfd_luo_folio_ser)
>> per entry and initialize each entry feature header in
>> memfd_luo_preserve_folios(). On the incoming path in
>> memfd_luo_discard_folios() and memfd_luo_retrieve_folios(), validate each
>> entry feature header with kho_ser_validate() and advance between entries
>> using fhdr->size so entries written with a different feature layout are
>> traversed accurately.
>
> No. The flags in each folio entry is a part of memfd's ABI. These flags
> don't have an ABI of their own. If the layout of memfd_luo_folio_ser
> changes, it goes in the memfd_luo_ser flags.
>
> Doubling the memory needed to preserve a memfd is not acceptable.

Based on recent discussion in hypervisor liveupdate meeting, we decided to omit
the kho_ser_hdr for collection entries and we will handle any changes to
their ABI by their parent structure. So for pci_dev_ser changes will be
handled by pci_ser feature header. and similarly memfd_luo_folio_ser
changes will be handled by memfd_luo_ser which is aligning with your
comment above.

I want to discuss on this approach, same I raised here [1]

collection entry that are allocated by kho_block can easily be
deserialized as kho block layer has entry_size that is also handed over
by previous kernel hence the current kernel can deserialize those
entries based on entry_size. There are no problem in this. (even
rollback is safe as well)

Collection entries that are allocated by kho_vmalloc, are part of an
array which resides inside a folio of order (= # of folios * sizeof(memfd_luo_folio_ser)).
During time of deserialization, kho_restore_vmalloc will just give the
array of pages (a folio) that should be deserialized in array of
collection entry which is memfd_luo_folio_ser, direct type cast with +1
in loop will not work as the size of memfd_luo_folio_ser might differ
across kernel. So, Like I suggested to have collection entry size in the
parent structure (folio_ser_entry_size) is acceptable design here?

struct memfd_luo_ser {

       ...
       <kho_vmalloc ptr>
       u64 folio_ser_entry_size;
}

~Tarun

[1]: https://lore.kernel.org/all/9huzmrrbpb7w.fsf@tarunix.c.googlers.com/

>
> [...]
>
> -- 
> Regards,
> Pratyush Yadav
