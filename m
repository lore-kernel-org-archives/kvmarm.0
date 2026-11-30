Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050533;
	b=iKH2W1g8ZON1NLP1SQfMYJU+a76N/WEsuUlZWUuXzAUMZfpfkuEOeWWOBqFKRAsFqjo7
	 KfaF4rsFh4lC2ju9yVSzbnTcsT9Y2AgzDw+1XXD4nEtHJlpzLcR4KRBCLWYKX4aW+QQqc
	 Ym8+BRpmodZslIIpU1MJAbCKO+P0Qn4ZbsS8l3p/OkNsvu7o0wSTEabjv6noSHCkJgsBd
	 OzxcytiKtBhf+kchGObMWfu4K0g6m76nYUgHgd/q2Sd5wJqpd6LxBrmkG5mN1q0VARqPw
	 YZkJA2FvewNPp8rIZE0ZEZ8fOuyEPEDRyB0gnXtNrcMvZxobQJ09jaiVIZ0EZz58g8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050533;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=N/2QW8MRWPS6kYum+Uu0aCsMOUutPXMcG6lpXv84Zn0=;
	b=CYQBdHPDjf/9H4Vhw5gma1bbPMGfxTZHStEuoPGzdjFxlxPA5HU8Q8K9SgwrQ53OfQn2
	 XG6Hws4fUAXHzNQUD5UJw6DIGOv5FgnnVXxp4ItvEa8iWrN6YZ9R7o0yIXmg+BOrZ8chk
	 BfoqrXUF+ILV2U15i1RyI3jYCxocUBqwErEjQowA+zWML8WxGjktq6PZC5HGE5d0A0HfE
	 jLrVJLjTBpNfu35uz3ldn9KvOt0MnhxulYI/5Uk3nWdwT8k/wqS2M/NCaOTi+An7T98tT
	 9IJmhyzEetf/ZcLc2cx192hcdhPjpLromaRmpZbYxIaXfCh6Ei+t2J3eX4bROJlY/Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YJexuSAZ;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C108F606A31C
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 14:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C108F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YJexuSAZ
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c50681426b9so86916666b.3
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 06:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796050531; x=1796655331; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N/2QW8MRWPS6kYum+Uu0aCsMOUutPXMcG6lpXv84Zn0=;
        b=YJexuSAZ+SRB/zKVvUEqsdsAGB+nccaqpqmqEHfqyvgRRUSFyjaGtnV53SKAtIyPZd
         LGmC+EqN6JqT2LFjMLZ0Rpp5b9KPwHg8cDEbzmB9KhT1uM6DWDBFuUDzIcrOPa5QgFuq
         EamSU3tLvrB0V6XwbfthRS2wJtW8XoGImrmNchBG8pWTJlIJ6k+wtMRnV+131r6sEeVd
         pnYL2VGX3m+ueyx+2RG6+rJHW+6LmBguP6eDSVDC9WqNb+OFravkVUMRw82dmlCFIroN
         k5efbfyNExa2ELBj3gwMyoTz2yLCnigiz/Uohhk79J2MeJG80y+xVbSpdU6hDWuGpAC6
         Sndw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796050531; x=1796655331;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N/2QW8MRWPS6kYum+Uu0aCsMOUutPXMcG6lpXv84Zn0=;
        b=q2CZ0KPwB3JiZAJkj8TCP9BiF6rpXePGaQPnEQvRKPTAflmdNRU4sFE+utj52wtPIE
         wUpEGPgCP3eu0w4IuhaUOfnXILGw5sQuiTJwbJzif6NRIkCZvpeW8j9+SWz0mNAl/Zz3
         LkD0yWmVfmzPIhyUIWkBqBAScaqhls8n5XcVBWGwTaYvYmewZ7cK6QfimEQROoUTzTH3
         khshFQmQWd7AjxCfIwqPCAOu8mTwyxlfw5d0DahJGgAdui3lO+jirfI7IJgUDb2tm9zC
         YchzG7iN2akEyy9BkjDlUWk7k4R2hBrcQ3SOCjY+KhhqiSbbPpNB1/fnVT/yWXE8xpZr
         9h6g==
X-Forwarded-Encrypted: i=1; AL+hErHWGZskL7oVIIvbx+F2bTwH+FZs72T+cpaIrRVLGusbOsHlcsoRpwi4yJUGgmFYagvgGvgFSfY=@lists.linux.dev
X-Gm-Message-State: APuU4Z8sM3voTS8D9TPx0brEJ2J9syKHqJYl/AihExRKN73wGBorGj66
	AUcFbB/V7D+fUkZElotPfHfrj3EaBubb672weJv67o7YR9zkpM13XywlauIzYsfaV1x10Gx/fhI
	5CSkTp1SCbywmsNrxuQ==
X-Received: from ejbca20.prod.google.com ([2002:a17:906:a3d4:b0:c33:12e4:e7d0])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:1b1a:b0:c50:52b4:eb04 with SMTP id a640c23a62f3a-c513a99a675mr2654892966b.16.1796050530840;
 Mon, 30 Nov 2026 06:55:30 -0800 (PST)
Date: Mon, 30 Nov 2026 14:55:30 +0000
In-Reply-To: <avntYdLF2xvDh47A@kernel.org>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
References: <20261110050202.529473-1-tarunsahu@google.com> <20261110050202.529473-3-tarunsahu@google.com>
 <DMRK0PU0VCN3.15F59WLOQ05P4@soleen.com> <avntYdLF2xvDh47A@kernel.org>
Message-ID: <9huzv75emkrh.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 02/19] kho: block: Record the entry size in the block header
From: tarunsahu@google.com
To: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>
Cc: robin.murphy@arm.com, maz@kernel.org, will@kernel.org, 
	David Matlack <dmatlack@google.com>, Alexander Graf <graf@amazon.com>, seanjc@google.com, jgg@nvidia.com, 
	loganodell@google.com, arnd@arndb.de, dwmw2@infradead.org, 
	baolu.lu@linux.intel.com, Bjorn Helgaas <bhelgaas@google.com>, oupton@kernel.org, 
	alex@shazbot.org, gle.com@google.com, pbonzini@redhat.com, 
	Andrew Morton <akpm@linux-foundation.org>, kevin.tian@intel.com, joro@8bytes.org, 
	kvmarm@lists.linux.dev, linux-pci@vger.kernel.org, 
	Pratyush Yadav <pratyush@kernel.org>, kexec@lists.infradead.org, kvm@vger.kernel.org, 
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	skhawaja@google.com, sagis@google.com, linux-arch@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Mike Rapoport <rppt@kernel.org> writes:

> On Tue, Nov 10, 2026 at 08:10:32AM -0500, Pasha Tatashin wrote:
>> On Tue Nov 10, 2026 at 12:01 AM EST, Tarun Sahu wrote:
>> > Subsystems using the KHO Serialization Blocks framework currently do
>> > not record the serialized entry size in the block header. The entry size
>> > is only known to individual callers, which must track and store it in an
>> > owning serialized data structure. If a newer source kernel adds fields
>> > to an entry, the changed entry size breaks the stride when an older
>> > target kernel iterates over blocks.
>> >
>> > Add an entry_size field to struct kho_block_header_ser. On the outgoing
>> > side, record bs->entry_size into every block header during allocation.
>> > During restoration, derive the entry stride directly from the block
>> > header instead of relying on caller-supplied dimensions. The
>> > kho_block_set_init() interface remains unchanged. A zero entry size,
>> > or one that differs between blocks of a set, is rejected during
>> > restoration.
>> >
>> > This change modifies the serialized layout of struct kho_block_header_ser
>> > and shifts the offset of serialized entries within preserved blocks.
>> > Bump KHO_FDT_COMPATIBLE from kho-v4 to kho-v5 so that pre-v5 and post-v5
>> > kernels cleanly reject mismatched handover state during boot. Also
>> > update the stale compatible string example in the documentation.
>> >
>> > Suggested-by: Pratyush Yadav <pratyush@kernel.org>
>> > Signed-off-by: Tarun Sahu <tarunsahu@google.com>
>> > ---
>> >  include/linux/kho/abi/block.h          | 10 ++++----
>> >  include/linux/kho/abi/kexec_handover.h |  6 ++---
>> >  kernel/liveupdate/kho_block.c          | 32 +++++++++++++++++++++++---
>> >  3 files changed, 38 insertions(+), 10 deletions(-)
>> >
>> > diff --git a/include/linux/kho/abi/block.h b/include/linux/kho/abi/block.h
>> > index 36bdbaf9b3b8..a40b0906c821 100644
>> > --- a/include/linux/kho/abi/block.h
>> > +++ b/include/linux/kho/abi/block.h
>> > @@ -40,9 +40,10 @@
>> >  
>> >  /**
>> >   * struct kho_block_header_ser - Header for the serialized data block.
>> > - * @next:  Physical address of the next struct kho_block_header_ser.
>> > - * @count: The number of entries that immediately follow this header in the
>> > - *         memory block.
>> > + * @next:       Physical address of the next struct kho_block_header_ser.
>> > + * @count:      The number of entries that immediately follow this header in the
>> > + *              memory block.
>> > + * @entry_size: The size in bytes of each serialized entry in the block.
>> >   *
>> >   * This structure is located at the beginning of a block of physical memory
>> >   * preserved across a kexec. It provides the necessary metadata to interpret
>> > @@ -51,9 +52,10 @@
>> >  struct kho_block_header_ser {
>> >  	u64 next;
>> >  	u64 count;
>> > +	u64 entry_size;
>> >  };
>> >  
>> > -static_assert(sizeof(struct kho_block_header_ser) == 16);
>> > +static_assert(sizeof(struct kho_block_header_ser) == 24);
>> >  static_assert(!IS_ENABLED(CONFIG_64BIT) ||
>> >  	      __alignof__(struct kho_block_header_ser) == 8);
>> 
>> The above change goes away once my comment on the previous patch 
>> is addressed.
>> 
>> >  
>> > diff --git a/include/linux/kho/abi/kexec_handover.h b/include/linux/kho/abi/kexec_handover.h
>> > index 2f4fb9c63942..6f12f5037ea5 100644
>> > --- a/include/linux/kho/abi/kexec_handover.h
>> > +++ b/include/linux/kho/abi/kexec_handover.h
>> > @@ -41,7 +41,7 @@
>> >   *   restore the preserved data.::
>> >   *
>> >   *     / {
>> > - *         compatible = "kho-v3";
>> > + *         compatible = "kho-v5";
>> >   *
>> >   *         preserved-memory-map = <0x...>;
>> >   *
>> > @@ -62,7 +62,7 @@
>> >   *     };
>> >   *
>> >   *   Root KHO Node (/):
>> > - *     - compatible: "kho-v3"
>> > + *     - compatible: "kho-v5"
>> 
>> These are just examples, don't update them.
>> 
>> >   *
>> >   *       Identifies the overall KHO ABI version.
>> >   *
>> > @@ -90,7 +90,7 @@
>> >   */
>> >  
>> >  /* The compatible string for the KHO FDT root node. */
>> > -#define KHO_FDT_COMPATIBLE "kho-v4"
>> > +#define KHO_FDT_COMPATIBLE "kho-v5"
>> >  
>> >  /* The FDT property for the preserved memory map. */
>> >  #define KHO_FDT_MEMORY_MAP_PROP_NAME "preserved-memory-map"
>> > diff --git a/kernel/liveupdate/kho_block.c b/kernel/liveupdate/kho_block.c
>> > index 0d2a342ef422..9b148009085e 100644
>> > --- a/kernel/liveupdate/kho_block.c
>> > +++ b/kernel/liveupdate/kho_block.c
>> > @@ -16,6 +16,12 @@
>> >   * array of serialized entries. Multiple blocks are linked together via a
>> >   * physical pointer in the header, forming a linked list that can be easily
>> >   * traversed in both the current and the next kernel.
>> > + *
>> > + * Each block header also records the size of its entries. A newer kernel may
>> 
>> "newer kernel" does not make sense in the documentation comment, as any 
>> kernel can do that. I would suggest "outgoing kernel." 
>
> My understanding that here "newer" kernel refers to a newer kernel version
> rather than incoming or outgoing. So the docs should say something like
> "different kernel versions may have different size of the entry"

Yes, Mike, this suggestion is more clear. Ack.

~Tarun


>
>> By the way, in this series you use the terms "source" and "destination"
>> kernel, whereas traditionally we have used "outgoing" and "incoming."
>> While both conventions work, it would be preferable to maintain
>> consistency.
>
> -- 
> Sincerely yours,
> Mike.
