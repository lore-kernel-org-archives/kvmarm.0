Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054536;
	b=oZLKA3w4527n+sEEry/dHqxqmjB37xkUI+8afo+dSflBKh1QJnmI9qRaDVz0h+QCjdZS
	 g99HrF9hoNKPjNVuOwtVxqRiZlKnojyLsaFvHzi/7KfTb6XHOBq33LdmfomD8UUg++pFG
	 DMP6zEP5vC1A7WvL60DyP+qcvxskNNGYJT1q5fCzRoGd+QZM36Qs6ASyCQpiAsU6/iFaz
	 dqCCdJWNdPYtg3MmU/s/PfGsrzCKHgJtBN6tffq04T4fNFG0n3f+grvhT+ehSvOh+zch9
	 bKlw2MIGzmkn5NLB++xjH43kiZ//0VL7bKbx3l8oYu16EMMFF3ZR1G8LAppB+nBeWUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=e6DVE/kl3ZO4rETH4bf9D1CwTexOPpZY5jEP3xbOXkw=;
	b=rsZx954nNLBdiaFwXLxYnbSKS+IVIlWjkVztyea9dbvNB+KQWs1sIrIO4w2sIQAKMfqp
	 HvKeRhi/srKKJSfhtI4xN7IrWja7Bk6EEf+Y5dWwoZvOtP+LCXH+7efSdj2OjDhgP6UIJ
	 CwWdh7V7kM4mbgXM+6uuteWMQfxMZFArRL9VnVrm9IRuiZkTCmTOojSk3OJN1DEevgXeo
	 2DiWYsAJ7xF3/GfigZDCHgLqcoUgNjbPL+ULSlxf0eBZsMkf54jK9X8lId3IfpIAk5gJE
	 VxbaV6XJ9jNOciCYoTcboargoQZYhov/LEEbfe+GwSoz3Wo2ZNxrlcz3X9pbwEAL0eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l1Y9HPH4;
	arc=none smtp.remote-ip=209.85.218.69
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D304A606A31C
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 16:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D304A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--tarunsahu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=l1Y9HPH4
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c505ee610feso847414066b.2
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 08:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796054534; x=1796659334; darn=lists.linux.dev;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e6DVE/kl3ZO4rETH4bf9D1CwTexOPpZY5jEP3xbOXkw=;
        b=l1Y9HPH44l5mUrdjmCtNS97nMLQ6ZygmOKDuVow06jgBgDqSuDIojOCfCIeQT97Jas
         JgNyi2ePdz4VREyz6cRMRE6T+RYG1FZ4RicsXWbMwT2eXrmAsdIxEmztbW4gZqF87gYa
         sq/2qqOKfSsYTN8WTYewWKri4258ribsCpm5EjN17Mg+zFPW4vGp8Qh6TqIMdUrQzSOc
         IOiJHKcv7cHcqcN3zDaNYDNBsnHjRM504fqpc/FcJar4KL/n1ZXANuS57uCWisOW4JtK
         5XepRB2pHSjNpPg7yt8vaNRaOHZZNfrldWCGpeSEWD1WyUf29SMTHW0syzazNOLhR8tH
         fslg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054534; x=1796659334;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e6DVE/kl3ZO4rETH4bf9D1CwTexOPpZY5jEP3xbOXkw=;
        b=MjUFqhc61MJmEml+Cpe+lsaBM0U1M9iupIucXf7ZvffPL6DJ3BvDJwEo25sfhpM33B
         OSgMGmbD+loCXMqwHi0BO1H08drlv4IYunGHgI6i0x3ZvnZjmFhR4Avr4LukzLaTOPrT
         EiIpevq0094nqoPshKRYvLfao9zc6V62K91oCfKBqeyx8xBygFuokJ2BWFHAuWOVnO8h
         fGWebONwB/MZkTT6kSGnQEFJ8rzItrjbftmBx8aNQM17PVUVwDDsdp/ycz8P30Jbxjyy
         eAM1xIe97/S65QnORikQInFQkd3uZUwq1+cz0VaKDwueTvMzB+AFn+0H7FaWUVUdj6VJ
         fq5A==
X-Forwarded-Encrypted: i=1; AL+hErEZnXs/Rtb2YVMBOPS9H2BEkbTtPh/VEhTXhKki4RYMZeWp5TnCFcs/uZyjoYWQNxWPEQxClno=@lists.linux.dev
X-Gm-Message-State: APuU4Z8sYugY1DoO3lM/oakMOfDMMnGAD5eRzEz+EGrqe7cAWUQHh9Uv
	S9TJyx3u6f3MJ/Cch+JkcOLqqeZneLlNFM3JPkmjISwkbyY3uhl4IrIfhVVx9TEDJxyNDr+jUkw
	LjxVXI4JOuF2+Qg2KeA==
X-Received: from ejdf22.prod.google.com ([2002:a17:906:856:b0:c3f:75a:4837])
 (user=tarunsahu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:907:c491:b0:c25:91bc:ff55 with SMTP id a640c23a62f3a-c513ab0c6b4mr2651944366b.23.1796054533462;
 Mon, 30 Nov 2026 08:02:13 -0800 (PST)
Date: Mon, 30 Nov 2026 16:02:12 +0000
In-Reply-To: <2vxzo6bbwlqv.fsf@kernel.org>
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
 <2vxzo6bbwlqv.fsf@kernel.org>
Message-ID: <9huzse0imhob.fsf@tarunix.c.googlers.com>
Subject: Re: [PATCH v4 05/19] kho: Add feature header for fine-grained ABI compatibility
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

> Hi,
>
> Other than the general discussion around how we should lay out the bits,
> here's some quick code review.
>
> On Tue, Nov 10 2026, Tarun Sahu wrote:
> [...]
>> ---
>>  include/linux/kho/abi/feature.h | 372 ++++++++++++++++++++++++++++++++
>>  1 file changed, 372 insertions(+)
>>  create mode 100644 include/linux/kho/abi/feature.h
>>
>> diff --git a/include/linux/kho/abi/feature.h b/include/linux/kho/abi/feature.h
>> new file mode 100644
>> index 000000000000..55ff1b9e9b73
>> --- /dev/null
>> +++ b/include/linux/kho/abi/feature.h
>> @@ -0,0 +1,372 @@
>> +/* SPDX-License-Identifier: GPL-2.0 */
>> +
>> +/**
>> + * DOC: KHO Serialization Feature Header ABI
>> + *
>> + * Generic feature header for serialized binary data structures preserved
>> + * across kexec via KHO or Live Update Orchestrator (LUO).
>> + *
>> + * Serialized structures start with an 8-byte base header (struct kho_ser_hdr)
>> + * containing the total structure size (size, including header, flags, and
>> + * payload) in bytes, the number of required features (nr_required), and the
>> + * number of optional features (nr_optional). Following the header is a
>> + * flexible array of 64-bit flags entries (flags[]) containing one bit per
>> + * feature.
>> + *
>> + * Feature bits:
>> + *   - Required feature N is at bit N of flags[].
>> + *   - Optional feature N is at bit (nr_required + N) of flags[].
>> + *   - The number of __u64 entries in flags[] is
>> + *     DIV_ROUND_UP(nr_required + nr_optional, 64).
>> + *   - When nr_required == 0 and nr_optional == 0, flags[] has zero entries
>> + *     and the header is exactly 8 bytes.
>> + *
>> + * A set bit indicates that the feature is present in the payload.
>> + *
>> + * Deserialization truth table:
>> + *
>> + *   Source bit       Target            Action
>> + *   ----------       ------            ------
>> + *   Not set          -                 Accept: feature absent
>> + *   Optional set     unknown or known  Accept: ignore or use the data
>> + *   Required set     known             Accept: use the feature data
>> + *   Required set     unknown           Reject: -EOPNOTSUPP
>> + *
>> + * Validation trusts the incoming header: only set required feature bits at or
>> + * beyond the target's known required feature count are rejected (-EOPNOTSUPP).
>> + * Optional feature bits are never validated.
>
> I don't understand what this paragraph is supposed to mean.
>
>> + *
>> + * Defining features:
>> + *
>> + * A serialized structure defines its features using enums and registers with
>> + * DECLARE_KHO_SER()::
>> + *
>> + *   enum foo_ser_required {
>> + *           FOO_SER_REQ_BAR,
>> + *           __FOO_SER_NR_REQUIRED,
>> + *   };
>> + *
>> + *   enum foo_ser_optional {
>> + *           FOO_SER_OPT_BAZ,
>> + *           __FOO_SER_NR_OPTIONAL,
>> + *   };
>> + *
>> + *   struct foo_ser {
>> + *           __u64 base;     // base fields, always present
>> + *           __u64 bar;      // FOO_SER_REQ_BAR
>> + *           __u64 baz;      // FOO_SER_OPT_BAZ
>> + *   };
>> + *
>> + *   DECLARE_KHO_SER(foo_ser, 24,
>> + *                   __FOO_SER_NR_REQUIRED, __FOO_SER_NR_OPTIONAL);
>> + *
>> + *   // Serialize
>> + *   kho_ser_init(fhdr, foo_ser);
>> + *   ser = kho_ser_payload(fhdr, foo_ser);
>> + *   ser->bar = ...;
>> + *   kho_ser_set_required(fhdr, FOO_SER_REQ_BAR);
>> + *   ser->baz = ...;
>> + *   kho_ser_set_optional(fhdr, FOO_SER_OPT_BAZ);
>> + *
>> + *   // Restore
>> + *   err = kho_ser_validate(fhdr, foo_ser);
>> + *   ser = kho_ser_payload(fhdr, foo_ser);
>> + *   if (kho_ser_has_required(fhdr, FOO_SER_REQ_BAR))
>> + *           use ser->bar;
>> + *   if (kho_ser_has_optional(fhdr, FOO_SER_OPT_BAZ))
>> + *           use ser->baz;
>> + *
>> + * Rules:
>> + *   - Required and optional features each have their own enum, numbered
>> + *     independently from 0.
>> + *   - New features are only appended at the end of their enum, never
>> + *     reordered or reused.
>> + *   - The last entry of each enum (e.g. __FOO_SER_NR_REQUIRED) is the
>> + *     feature count passed to DECLARE_KHO_SER and stays last.
>
> Why are these rules? They read more like design patterns to me. Is there
> a reason for only using enums, and only using them in this form?
>
>> + *   - The fields of a new feature are appended at the end of the payload.
>> + *   - A reader accesses the fields of a feature only when its bit is set in
>> + *     the incoming header (kho_ser_has_required() or
>> + *     kho_ser_has_optional()), because an older source kernel does not
>> + *     serialize them.
>
> Nit: newer source kernel might also not serialize them. No point in
> saying that. It is enough to say that the field should not be used.

Right, Will update it. Thanks

>
>> + *   - Use required for data the target must understand to restore
>> + *     correctly, and optional for data it can safely ignore.
>> + *   - Variable length data that follows the payload, such as an array of
>> + *     entries, starts at fhdr->size, the size recorded by the source kernel,
>> + *     so it stays correct when a later feature appends fields to the
>> + *     payload.
>
> I don't understand this line.

This is for the fields in the serialized structure like kho_vmalloc in
memfd_luo_ser which also has feature header, So its length is variable.
Hence it should be added as a pointer and should be allocated in the
same area just after the parent ser structure which will be of
fhdr->size size and this size is preserved across kexec which will be
used during deserialization.



>
>> + *
>> + * Writing and reading:
>> + *
>> + * kho_ser_size(), kho_ser_init(), kho_ser_set_required() and
>> + * kho_ser_set_optional() (and the clear variants) use the values this
>> + * kernel registered with DECLARE_KHO_SER(), so they describe this
>> + * kernel's layout and are used when serializing.
>> + *
>> + * A reader of handed-over data uses only the incoming header:
>> + * kho_ser_validate(), kho_ser_hdr_size(), kho_ser_payload(),
>> + * kho_ser_has_required(), kho_ser_has_optional() and fhdr->size, so
>> + * it follows the layout of the kernel that wrote the data. On data
>> + * this kernel serialized, these give the same result.
>> + *
>> + * Use DECLARE_KHO_SER_HDR(name, *fhdr) (or const
>> + * DECLARE_KHO_SER_HDR(name, *fhdr)) to document which registered
>> + * structure a feature header pointer belongs to while verifying at
>> + * compile time that the structure is registered with DECLARE_KHO_SER().
>> + */
>> +
>> +#ifndef _LINUX_KHO_ABI_FEATURE_H
>> +#define _LINUX_KHO_ABI_FEATURE_H
>> +
>> +#include <linux/build_bug.h>
>> +#include <linux/err.h>
>> +#include <linux/errno.h>
>> +#include <linux/math.h>
>> +#include <linux/string.h>
>> +#include <linux/types.h>
>> +
>> +/**
>> + * struct kho_ser_hdr - Header for serialized data structures in KHO.
>> + * @size:        Total size in bytes (header + flags + payload).
>> + * @nr_required: Number of required features known to the source kernel.
>> + * @nr_optional: Number of optional features known to the source kernel.
>> + * @flags:       Bitmask of present features (required, then optional).
>> + */
>> +struct kho_ser_hdr {
>> +	__u32 size;
>> +	__u16 nr_required;
>> +	__u16 nr_optional;
>> +	__aligned_u64 flags[];
>> +};
>
> Nit: why __u32 and so on? This isn't a uAPI header.

Yes, Received the same feedback by Pasha. I will update it. Thanks

>
>> +
>> +static_assert(sizeof(struct kho_ser_hdr) == 8);
>> +static_assert(__alignof__(struct kho_ser_hdr) == 8);
>> +
>> +#define KHO_SER_NR_FLAGS(nr_required, nr_optional) \
>> +	DIV_ROUND_UP((__u32)(nr_required) + (__u32)(nr_optional), 64)
>
> That's not number of flags, that the number of bits in the bitmap.
> Reading KHO_SER_NR_FLAGS() would make me think this is just nr_required
> + nr_optional.

I could think three name

KHO_SER_FLAGS_SIZE
KHO_SER_FLAGS_LEN
KHO_SER_FLAGS_WORDS

which one is more clearer?

>
>> +
>> +/**
>> + * kho_ser_hdr_size - Calculate header size in bytes including flags.
>> + * @fhdr: Pointer to the serialization header.
>> + *
>> + * Return: Size of the header and flags array in bytes.
>> + */
>> +static inline size_t kho_ser_hdr_size(const struct kho_ser_hdr *fhdr)
>> +{
>> +	return sizeof(*fhdr) + sizeof(__u64) *
>> +		KHO_SER_NR_FLAGS(fhdr->nr_required, fhdr->nr_optional);
>> +}
>> +
>> +/**
>> + * kho_ser_set_required - Mark a required feature present in the payload.
>> + * @fhdr:  Pointer to the serialization header.
>> + * @feat: Required feature index to set.
>> + */
>> +static inline void kho_ser_set_required(struct kho_ser_hdr *fhdr, unsigned int feat)
>> +{
>> +	if (feat < fhdr->nr_required)
>> +		fhdr->flags[feat / 64] |= 1ULL << (feat % 64);
>
> fhdr->flags[BIT_ULL_WORD(bit)] |= BIT_ULL_MASK(bit);
>
> Is way more readable.
>
> Also,
>
> using the below avoids repeating this incantation multiple times.
>
> static inline void __kho_ser_set_bit(struct kho_ser_hdr *fhdr, unsigned int bit)
> {
> 	fhdr->flags[BIT_ULL_WORD(bit)] |= BIT_ULL_MASK(bit);
> }
>
> static inline bool __kho_ser_test_bit(const struct kho_ser_hdr *fhdr, unsigned int bit)
> {
> 	return fhdr->flags[BIT_ULL_WORD(bit)] & BIT_ULL_MASK(bit);
> }
>

Yes it is more clean, Will update it thanks.

>> +}
>> +
>> +/**
>> + * kho_ser_clear_required - Clear a required feature in the payload.
>> + * @fhdr:  Pointer to the serialization header.
>> + * @feat: Required feature index to clear.
>> + */
>> +static inline void kho_ser_clear_required(struct kho_ser_hdr *fhdr, unsigned int feat)
>> +{
>> +	if (feat < fhdr->nr_required)
>> +		fhdr->flags[feat / 64] &= ~(1ULL << (feat % 64));
>> +}
>> +
>> +/**
>> + * kho_ser_set_optional - Mark an optional feature present in the payload.
>> + * @fhdr:  Pointer to the serialization header.
>> + * @feat: Optional feature index to set.
>> + */
>> +static inline void kho_ser_set_optional(struct kho_ser_hdr *fhdr, unsigned int feat)
>> +{
>> +	if (feat < fhdr->nr_optional) {
>> +		unsigned int bit = (unsigned int)fhdr->nr_required + feat;
>> +
>> +		fhdr->flags[bit / 64] |= 1ULL << (bit % 64);
>> +	}
>> +}
>> +
>> +/**
>> + * kho_ser_clear_optional - Clear an optional feature in the payload.
>> + * @fhdr:  Pointer to the serialization header.
>> + * @feat: Optional feature index to clear.
>> + */
>> +static inline void kho_ser_clear_optional(struct kho_ser_hdr *fhdr, unsigned int feat)
>> +{
>> +	if (feat < fhdr->nr_optional) {
>> +		unsigned int bit = (unsigned int)fhdr->nr_required + feat;
>> +
>> +		fhdr->flags[bit / 64] &= ~(1ULL << (bit % 64));
>> +	}
>> +}
>> +
>> +/**
>> + * kho_ser_has_required - Check if a required feature is present in the payload.
>> + * @fhdr:  Pointer to the serialization header.
>> + * @feat: Required feature index to check.
>> + *
>> + * Return: True if the feature is present, false otherwise or if the index
>> + *         exceeds the header's known required feature count.
>> + */
>> +static inline bool kho_ser_has_required(const struct kho_ser_hdr *fhdr,
>> +					unsigned int feat)
>> +{
>> +	if (feat >= fhdr->nr_required)
>> +		return false;
>> +	return !!(fhdr->flags[feat / 64] & (1ULL << (feat % 64)));
>> +}
>> +
>> +/**
>> + * kho_ser_has_optional - Check if an optional feature is present in the payload.
>> + * @fhdr:  Pointer to the serialization header.
>> + * @feat: Optional feature index to check.
>> + *
>> + * Return: True if the feature is present, false otherwise or if the index
>> + *         exceeds the header's known optional feature count.
>> + */
>> +static inline bool kho_ser_has_optional(const struct kho_ser_hdr *fhdr,
>> +					unsigned int feat)
>> +{
>> +	unsigned int bit;
>> +
>> +	if (feat >= fhdr->nr_optional)
>> +		return false;
>> +	bit = (unsigned int)fhdr->nr_required + feat;
>> +	return !!(fhdr->flags[bit / 64] & (1ULL << (bit % 64)));
>> +}
>> +
>> +/**
>> + * __kho_ser_init - Initialize a serialization header and flags.
>> + * @fhdr:          Pointer to the memory for the serialization header.
>> + * @payload_size: Size of the payload structure in bytes.
>> + * @nr_required:  Number of required features known by the caller.
>> + * @nr_optional:  Number of optional features known by the caller.
>> + */
>> +static inline void __kho_ser_init(struct kho_ser_hdr *fhdr, __u32 payload_size,
>> +				  __u16 nr_required, __u16 nr_optional)
>
> I really dislike all the __u32, __u16 and so on. This isn't uAPI code,
> so should use plain u32, u16 and so on.

Agreed and will update it.

>
>> +{
>> +	__u32 nr_flags = KHO_SER_NR_FLAGS(nr_required, nr_optional);
>
> flags_size or something like that. nr_flags reads like number of
> _actual_ flags.

Yes, as mentioned above, I could think of flags_size, flags_len or
flags_words.

which one looks more clear?

>
>> +
>> +	fhdr->size = sizeof(*fhdr) + sizeof(__u64) * nr_flags + payload_size;
>> +	fhdr->nr_required = nr_required;
>> +	fhdr->nr_optional = nr_optional;
>> +	memset(fhdr->flags, 0, sizeof(__u64) * nr_flags);
>> +}
>> +
>> +/**
>> + * __kho_ser_payload - Return pointer to the payload following the header.
>> + * @fhdr: Pointer to the serialization header.
>> + *
>> + * Return: Pointer to payload memory immediately after the flags array.
>> + */
>> +static inline void *__kho_ser_payload(const struct kho_ser_hdr *fhdr)
>> +{
>> +	return (void *)((const char *)fhdr + kho_ser_hdr_size(fhdr));
>
> return (void *)fhdr + kho_ser_hdr_size();
>
> does the same thing and is simpler.
Yeah, Will update it.

>
>> +}
>> +
>> +/**
>> + * __kho_ser_validate - Validate an incoming header against target capabilities.
>> + * @fhdr:                Pointer to the serialization header.
>> + * @target_nr_required: Number of required features supported by the target.
>> + *
>> + * Checks that the source did not set any required feature bits that the target
>> + * kernel does not support (index >= @target_nr_required).
>> + *
>> + * Return: 0 if all required features are supported, or -EOPNOTSUPP on failure.
>> + */
>> +static inline int __kho_ser_validate(const struct kho_ser_hdr *fhdr,
>> +				     __u16 target_nr_required)
>> +{
>> +	unsigned int i;
>> +
>> +	for (i = target_nr_required; i < fhdr->nr_required; i++) {
>> +		if (fhdr->flags[i / 64] & (1ULL << (i % 64)))
>
> Same here, this incantation should go away.

Yes, Agreed above. Thanks

>
>> +			return -EOPNOTSUPP;
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +/**
>> + * DECLARE_KHO_SER - Register a serialized payload structure with KHO.
>> + * @name:         Structure tag name (e.g. luo_ser).
>> + * @payload_size: Compile-time expected size of struct @name in bytes.
>> + * @nr_required:  Total number of defined required features.
>> + * @nr_optional:  Total number of defined optional features.
>> + *
>> + * Size and 8-byte alignment are asserted under CONFIG_64BIT: KHO and LUO are
>> + * 64-bit only, while !CONFIG_KEXEC_HANDOVER stubs pull ABI headers into
>> + * 32-bit builds where u64 has 4-byte or 2-byte alignment.
>> + */
>> +#define DECLARE_KHO_SER(name, payload_size, nr_required, nr_optional)	\
>> +	static_assert(!IS_ENABLED(CONFIG_64BIT) ||			\
>> +		      sizeof(struct name) == (payload_size),		\
>> +		      "struct " #name " size mismatch");		\
>> +	static_assert(!IS_ENABLED(CONFIG_64BIT) ||			\
>> +		      __alignof__(struct name) == 8,			\
>> +		      "struct " #name " must be 8-byte aligned");	\
>> +	extern struct kho_ser_hdr __kho_ser_hdr_##name;			\
>> +	enum {								\
>> +		__KHO_SER_SIZE_##name = (payload_size),			\
>> +		__KHO_SER_NR_REQUIRED_##name = (nr_required),		\
>> +		__KHO_SER_NR_OPTIONAL_##name = (nr_optional),		\
>> +	}
>
> Yeah, I agree with Pasha and Chris. Plain types are much better.
>
Yes, agreed. Will remove it and use a proper variable name with a
comment instead.


Thanks for reviewing it.
~Tarun

> [...]
>
> -- 
> Regards,
> Pratyush Yadav
