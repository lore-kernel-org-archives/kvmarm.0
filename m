Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=68.232.139.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797485792;
	b=RoTmATA8ZmwO0rGRAv/pxbyiPB9LCc8RrxgCppGyqGTpGGDwp+AXnyyRtsMdUzQzjuz0
	 F5/oJGPkEv2cXaBivxrEgN9GCGmoxqsSfWaS41APb//77VhkvVlkloiWQFMfusTaMg4o4
	 3GoeHj0LnJ804yGsFms8IEG6Ctm4ttOpF66HTEK76vsxc/xmkkCeh3SAvB1XlGOuA5dIu
	 /orbXyYuOpWvuVgsCiQvLJXtZRIsBmHR0V9zcj4GpVBUGMPsBHCZHeew19rCTmt6KZl5X
	 XIJ0k3ug+1K97Y6josx1TTdstnsooed+uEtg3NUYeoF2qdRM2G2+iDLW5LM4kp41pyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797485792;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=7b4oDNfhGnogR/JSM9B2VPOdjKrPLZ2mwMJOsyTRXhA=;
	b=TvEBlYmLeA5vG7X8cXllbFPdEYCuvQ7lsJA5S65lXLdI+585ZUq+PHggal1vFtLV0J7P
	 r5zkI1Mm7wuinOejN9SkvOP8ECw6bxOZpZY1rtyDpW99opCRPdwmzEhaFgsR024O7+Ftk
	 SJ+5i939qaw5ToRxXHrzgkN/VFEzpxRhEdYmgF6b4XWm6PAN2kdWFYyaWss/W0Y0cIvli
	 UyOIvZja15guPUrK5ff0Lv+4TjdPLBCwpinRwfM82VK779H9iXT58fI4zQJaU8llDDIgJ
	 RdYnDcDgeIEkvbgREZLcI1wU9kY5s+qcU9EYsaoheMlwI6o2B3qUd7z2piGUZvk+8vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fujitsu.com;
	spf=pass smtp.mailfrom=fujitsu.com;
	dkim=pass header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=eqA5xLXn;
	arc=none smtp.remote-ip=68.232.139.139
Received: from esa6.hc1455-7.c3s2.iphmx.com (esa6.hc1455-7.c3s2.iphmx.com [68.232.139.139])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 675DB606A32A;
	Thu, 17 Dec 2026 05:36:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 675DB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fujitsu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fujitsu.com header.i=@fujitsu.com header.a=rsa-sha256 header.s=fj2 header.b=eqA5xLXn
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple;
  d=fujitsu.com; i=@fujitsu.com; q=dns/txt; s=fj2;
  t=1797485791; x=1829021791;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=1GXZw8pv1WMUzuHOD3Nr0ZifGIaFYGwq0PPIAKwwJOU=;
  b=eqA5xLXn78thW3+1N8085p26pvCZIy1qXQY/tQqon0B9dCwqP8VZHdvm
   6P3sE/PXVOcSbU7k+kaZ2WwJNOI9ekc+TucCR3bCspFFjM2VLve+CAxom
   T6CYPgxPahvoF3qI844n2jZXG4rzUziqKpFwRusElls97xEW3egrcz0c5
   cIFhiY7Jo22StHxM2NOVmdwrcW1ihFK0EYRR1m1H2czcUo59CevwKg/62
   BZ6UmtpIa3RePxuq2oxm/JzWbUFCmJ/4lZ6wuw0mIFssVMBfi7YH+vztS
   CL6j8O4pFFQrPdMryA8L0BkvjFv5M0hGa8xidcQZJSDV7cwb3WZ90W2q9
   Q==;
X-CSE-ConnectionGUID: w2QcZy5kQDK0jH2Jpbbsyg==
X-CSE-MsgGUID: 5sGyVyJ7SzikwRQWMZldEQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="269947432"
X-IronPort-AV: E=Sophos;i="6.29,107,1794841200"; 
   d="scan'208";a="269947432"
Received: from gmgwnl01.global.fujitsu.com ([52.143.17.124])
  by esa6.hc1455-7.c3s2.iphmx.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 14:36:24 +0900
Received: from az2nlsmgm4.fujitsu.com (unknown [10.150.26.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by gmgwnl01.global.fujitsu.com (Postfix) with ESMTPS id 6693010000ED;
	Thu, 17 Dec 2026 05:36:24 +0000 (UTC)
Received: from az2nlsmom1.o.css.fujitsu.com (unknown [10.150.26.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by az2nlsmgm4.fujitsu.com (Postfix) with ESMTPS id 241C9100594B;
	Thu, 17 Dec 2026 05:36:24 +0000 (UTC)
Received: from FCCLS0092175.localdomain (unknown [10.8.239.116])
	by az2nlsmom1.o.css.fujitsu.com (Postfix) with SMTP id C6E92826C99;
	Thu, 17 Dec 2026 05:36:15 +0000 (UTC)
Date: Thu, 17 Dec 2026 14:36:10 +0900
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
Subject: Re: [PATCH v8 01/12] KVM: arm64: Reject stage-2 access flag faults
 for protected VMs
Message-ID: <ayN0tPPxHtYEQ9Zm@FCCLS0092175.localdomain>
References: <20261216161749.161009-1-steven.price@arm.com>
 <20261216161749.161009-2-steven.price@arm.com>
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
In-Reply-To: <20261216161749.161009-2-steven.price@arm.com>

On 12/16 16:17, Steven Price wrote:
> Protected VMs do not use stage-2 access flags. Reject an unexpected
> access flag fault before calling handle_access_fault(), which cannot
> make the mapping young for pKVM and would otherwise report the fault as
> handled.
> 
> This applies to both pKVM and CCA realms, so establish the common
> behavior before introducing realm stage-2 MMU operations.
> 
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Kohei Enju <enju.kohei@fujitsu.com>

> ---
> New patch for v8
> ---
>  arch/arm64/kvm/mmu.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
> index 1db10d8d6db7..0607ee9dc5d2 100644
> --- a/arch/arm64/kvm/mmu.c
> +++ b/arch/arm64/kvm/mmu.c
> @@ -2562,6 +2562,11 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>  	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>  
>  	if (esr_fsc_is_access_flag_fault(esr)) {
> +		/* Protected VMs have no stage-2 access flags. */
> +		if (WARN_ON_ONCE(kvm_vm_is_protected(kvm))) {
> +			ret = -EFAULT;
> +			goto out_unlock;
> +		}
>  		handle_access_fault(vcpu, fault_ipa);
>  		ret = 1;
>  		goto out_unlock;
> -- 
> 2.43.0
> 
