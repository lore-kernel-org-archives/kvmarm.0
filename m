Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=139.138.36.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398369;
	b=3V4vhc7E0oviC7+prKQAgvQ3utaFH+dV0T3YUPiI0kyAbAgaM70qMKLLfZKNEAA2RynR
	 A7XrkHKQ8DFCsYLZM+hwPTgU+lsZAtqjDR7RfFoZX+xaKLMzmJopRf+E/oht6PE36OhK0
	 pkzrIzY/Obbg1SACGrFNvK0rY0ToadjGybgnKwUW0T36awtYcpRH0OZQIZJK84uJAaRxZ
	 EVTSZRsiOrQN5G+eQ9eIispjn9v86rpI5K9CQmzNvMyWpgTYr/fY5V8jHWFIfjPcUmNWR
	 MEu7T9EI0FQjXYw7X719oF85sR3Q1uiXok4xaHj1HiQBqlumIv/LmxfvsAsiZcYRCww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398369;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=2aSgOy7W8TbMb0StW7pQbeCT7Aruuh3sx7aNg6Dmq3k=;
	b=AQXMrJFjoJGez9xjH4nomdjiN7V5VtAVFjZHY73tblFR9IR/2j+4VHxG47Mi28d7X5g4
	 mNWqOFCRlksqDdth+H/M9gowc24uox8o8SrfOJL/0HcCil6qfV0qNxtjjw8+QO0Aw86gj
	 Oi85gJseq+0NGIUfvPeT/YAp0U2Pxyrh+PSg3Crw3umcfbq3CxnA6GSXuEHtuQV/1Xo8H
	 xY4982u6f6sObKlUN+ucG7Q3UByJ4/kqTLYGC7pkW+eRT7LWi71yXixVCQiW5/8FfosLF
	 CvOOxzcj0ak01lB4R+7XNB3mtzBamcu5omt11XC7ggu5Cb5LiBqEg/jSoI+Vwux9fIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=fSLut4kx;
	arc=none smtp.remote-ip=139.138.36.225
Received: from esa10.hc1455-7.c3s2.iphmx.com (esa10.hc1455-7.c3s2.iphmx.com [139.138.36.225])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BA0606A322;
	Fri,  4 Dec 2026 15:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4BA0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=fSLut4kx
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1796398377; x=1827934377;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=JWgXC7v1jE897XlWF5dq9+lXq+Td95C82Qc8j8esiDQ=;
  b=fSLut4kxbG+g9C5Ln/+CPa0/pwK5ZC5t5ds+Eonv1VFbNcYLfkC4ExsH
   sAZeIwUYTHx+j0mfVexlMhTJgYNx6RhKUbJnNplR8BhSwEyRkxF2OZ/RB
   Hsw1wqQfVwaUaJUYZV5GwoOkVTv3nYqoFJwH6kXq61jSb7GcuYiHHf9G7
   sZMmAL7RAyykSSmxcwf4y7IpCwa+Vlc0UvVs4f6Tc7iRUUuZhw/arwrte
   BUZRXB6Si+GHZrqHxX1Dr2ViNP0Zqphvvzam8vU/X/VrPFCPhMxSDTELY
   nc2ug2wejYirYVMIkdB+sLS6yxTo8hyVKUa4wYSYhH3kEvnScZenm4D7d
   w==;
X-CSE-ConnectionGUID: X/+v01BqSveNnLcVffL85Q==
X-CSE-MsgGUID: b4LgYG7vTMikPzocTsmitw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="250465185"
X-IronPort-AV: E=Sophos;i="6.29,78,1794841200"; 
   d="scan'208";a="250465185"
Received: from gmgwuk01.global.fujitsu.com ([172.187.114.235])
  by esa10.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 00:32:49 +0900
Received: from az2uksmgm2.o.css.fujitsu.com (unknown [10.151.22.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwuk01.global.fujitsu.com (Postfix) with ESMTPS id E361482146C;
	Fri,  4 Dec 2026 15:32:40 +0000 (UTC)
Received: from az2nlsmom4.fujitsu.com (unknown [10.150.26.201])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2uksmgm2.o.css.fujitsu.com (Postfix) with ESMTPS id A22101801FDA;
	Fri,  4 Dec 2026 15:32:40 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.9.23.61])
	by az2nlsmom4.fujitsu.com (Postfix) with SMTP id 9866C201F3AC;
	Fri,  4 Dec 2026 15:32:31 +0000 (UTC)
Date: Sat, 5 Dec 2026 00:32:23 +0900
From: Kohei Enju <enju.kohei@fujitsu.com>
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, Joey Gouly <joey.gouly@arm.com>, 
	Alexandru Elisei <alexandru.elisei@arm.com>, Christoffer Dall <christoffer.dall@arm.com>, 
	Fuad Tabba <tabba@google.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, Lorenzo Pieralisi <lpieralisi@kernel.org>
Subject: Re: [PATCH v6 10/11] KVM: arm64: CCA: Support runtime faulting of
 memory
Message-ID: <axLa231LNq3xPN1Z@FCCLS0092175.localdomain>
References: <20261204115725.45272-1-steven.price@arm.com>
 <20261204115725.45272-11-steven.price@arm.com>
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261204115725.45272-11-steven.price@arm.com>

On 12/04 11:57, Steven Price wrote:
> At runtime, if the realm guest accesses an IPA without a stage-2
> mapping, then KVM fixes up the stage-2 mapping for the backing memory.
> 
> For memory in the lower (protected) region of IPA, verify that the
> corresponding guest_memfd page is private before delegating to the RMM.
> The RMM then maps the delegated page into the Realm.
> 
> For memory in the upper (shared) IPA region, map the backing page as
> non-secure memory. Check that a guest_memfd page is shared when the
> fault uses guest_memfd; ordinary userspace-backed memslots can only be
> mapped at unprotected IPAs and follow the normal user memory fault path.
> 
> If the fault IPA and guest_memfd attributes disagree then exit to
> userspace with KVM_EXIT_MEMORY_FAULT so the VMM can perform the required
> conversion. If a shared IPA has no memslot, KVM follows the existing
> MMIO or abort-injection path. The latter can result in injecting a SEA
> to the guest.
> 
> Realm faults may need to create RTTs, including when updating a
> mapping after a permission fault. Take the write side of mmu_lock
> and top up the MMU cache for these faults. Do not pre-fault Realm
> memory.

Hello Steve,

Not a review comment, but just a question for clarification.

My understanding is that this series and the following ones aim to
provide basic CCA/KVM functionality, leaving out optional features for
the initial upstream support.

I've been looking into supporting pre-faulting for CCA/KVM in the
future, and I'm not aware of any architectural blockers.

Are you aware of any potential blockers or limitations that might
prevent us from supporting pre-faulting in the future, or is it simply
being left out for now as an *optional* feature, as I assume?

Thanks,
Kohei
