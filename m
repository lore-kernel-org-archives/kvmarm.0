Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237485;
	b=uqxG/5ZIRB3I2tO3aH0KUeqZV4TZ2TU7EYnUpGHblGEpD6g8AphTvODIUidugzltsy/5
	 L6juhiLjMHkcbcZSSedNvgbfV52Eem8vcrz1WotHQK0LS6eP2rqo/EW1Ik1U0oRdc2RqK
	 DF2kQT8sU3cDH9CrOJdDFRIz3s+GDkmVKwOMAzVBVzt2rXQiF/tMlXJSz28IMvg4cSWU/
	 KrU9pJxCdKz50p1YpSgx2RPX7GK1zlgJ3pWUfgL7tqoqUOCKdYqkMkMskOpyYFyYEnRXb
	 Yia4Ece0HhWsGNEyPBulmxLgOaOKXuEwUDOLR11MtHcl66Vs2+cqCT9XjuwvKFnwoig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237485;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iUvYDFmGHedkN4jOQ2K+aG8nH7RrALi2n4gn10HtjwE=;
	b=f6uqt0uET4bgf950PUHDmR5b9pthfN1JaTsKdLpoBq9SR1hAb5uDV5ckSwFnVDCZ+hla
	 rfm3aO3HoWPPkhBpXobbkhGWlQV9SmJR9VXcF8WtL2BDSqRDb4ZC6F+qYScYzL/sF9KOR
	 VBg82V1I6VY9ZZ3VV6HB2Mfl576EYjag1MIYdvEh2o2N4/3yBUIGAQpYpUPNeJkKY5An+
	 TZCxsChSW37cZ2F3c1KH7tTBtpOHKByKnCh96BUR7iSg50dwhPAYJ2Z/+w6hSUgs1TnWR
	 tEHVgMfhfTPwYHpHxu4eFndGwchTDqooJEM7SY7COHSIFv5s73ucdPzQ1oEz6b4cJeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XZ6CnuLR;
	arc=none smtp.remote-ip=95.215.58.111
Received: from mta1.migadu.com (out-111.mta1.migadu.com [95.215.58.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1EB606A32C
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 08:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A1EB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=XZ6CnuLR
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=0Dq8J4FuGZ/ldLBT6a7ZvjFi7GT/IZ8CmDjN2xQwo3I=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797237483; v=1; x=1797842283;
 b=XZ6CnuLRbYJO/VdwlcxUeiVeEQrvOpFKXVweNeLSiM9Ub+QdrxFDMqiN5QDBSSs7jPUkQq1Q
 mkgPeNyKpcneYVHqiXzdl8FQ2Wqc8Xq/3r8yrHakFAPszqu93JiPHkJeNynMZrrRCq9h4Crj1er
 ob351OlCZnTK15Vu1XZFC0iQ=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id 162609bb1dfcbb20;
	Mon, 14 Dec 2026 08:38:02 +0000
X-Mizu-Trace-ID: 162609bb1dfcbb20
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-coco@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Will Deacon <will@kernel.org>,
	Oliver Upton <oliver.upton@linux.dev>,
	James Morse <james.morse@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Joey Gouly <joey.gouly@arm.com>,
	Alexandru Elisei <alexandru.elisei@arm.com>,
	Christoffer Dall <christoffer.dall@arm.com>,
	Fuad Tabba <tabba@google.com>,
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>,
	Gavin Shan <gshan@redhat.com>,
	Shanker Donthineni <sdonthineni@nvidia.com>,
	Alper Gun <alpergun@google.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Emi Kisanuki <fj0570is@fujitsu.com>,
	Vishal Annapurve <vannapurve@google.com>,
	WeiLin.Chang@arm.com,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Kohei Enju <enju.kohei@fujitsu.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Subject: Re: [PATCH v7 10/11] KVM: arm64: CCA: Support runtime faulting of memory
Date: Mon, 14 Dec 2026 08:37:57 +0000
Message-ID: <20261214083757.3352502-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210110722.31693-11-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com> <20261210110722.31693-11-steven.price@arm.com>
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

Hi Steven,

On Thu, 10 Dec 2026 11:07:20 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> diff --git a/arch/arm64/kvm/rmi.c b/arch/arm64/kvm/rmi.c
[...]
> +static int realm_map_unprotected(struct kvm *kvm,
> +				 unsigned long ipa,
> +				 kvm_pfn_t pfn,
> +				 unsigned long size,
> +				 enum kvm_pgtable_prot prot,
> +				 struct kvm_mmu_memory_cache *memcache,
> +				 phys_addr_t *mapped_top)
[...]
> +	if (prot & KVM_PGTABLE_PROT_R)
> +		flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_READ);
> +	if (prot & KVM_PGTABLE_PROT_W)
> +		flags |= FIELD_PREP(RMI_RTT_UNPROT_MAP_FLAGS_S2AP_MASK, RMI_S2AP_DIRECT_WRITE);

RMI_S2AP_DIRECT_READ is BIT(1) and RMI_S2AP_DIRECT_WRITE is BIT(0) in
include/linux/arm-smccc-rmi.h, while in S2AP direct encoding 0b01 is
read-only and 0b10 is write-only. When prot has KVM_PGTABLE_PROT_R
without KVM_PGTABLE_PROT_W (for example on empty_zero_page or a
PROT_READ VMA in a writable memslot), realm_map_unprotected() would map
that memory write-only. Swap those definitions in arm-smccc-rmi.h.

Cheers,
/fuad
