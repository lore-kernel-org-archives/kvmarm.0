Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.80
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238692;
	b=Cad3A1lh/YhK0CawoIOGfracFpj4Y58HXBr33qD+/Qp2vpoHaCiAGHQEb4yqrKSa6yHP
	 5E0KjHPAtRkQ93SWhh5OcfS8q7tsoVufcspK6OX9xkhtiLnay/AAZUULRS/EYjAMQAJJm
	 V0BH8w1EKRPvZ06KeuY/3gShZtUKUw02fRPTD7W+oFZYqRLa7LumS4FpxQIsiM95XGHhw
	 0ebXTVLAxx654uR+ejiajX7Ghk9AIbzEY/sfl1hSD8e/+hqofsXJ1NNfs8vm5QhcZro2L
	 2rh3RwR1rACJEDPqa2fU3Xz60ceG7/CDB/8gCkWKNm8xRHgf0UnkDRfsYD5rY3xoF1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238692;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AnRM+fTM7eIdWnDQ6OpEWZQCJTeWYCHYV9bE4OesmoI=;
	b=0sowLk8Q0AZJoqI3vxFKmMB9tBP+ft9gnOTgrI7Z8K0r+Ot95yKBUVcICZVeuPdaqrCM
	 LF5TViIKVvgsKZjQWzKL+ii5oTpJq/Edl8Iy8leotov+cCQKiyAcmQxORI/PjNkhyQPiV
	 HkbVa+onoyZsrDKlmxG51VHcT8EYOqou6ih84h/zxnbwtwbXhh4n/GJ2s5NRXVJfheWJG
	 d10jlk8uDCnBXbl/7CToSea5DvQBz+DY5sUvzb17m8CINGC0KfpNtBUD4ZVzeNlQmvWVl
	 VnQgsI3Ol4t6pH+hlxn7UCKLMzWL71eRtnaH4hjINLErm8KuDf8ER4gxhKafaoFUa+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q90dumUf;
	arc=none smtp.remote-ip=95.215.58.80
Received: from mta1.migadu.com (out-80.mta1.migadu.com [95.215.58.80])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4546D606A32C
	for <kvmarm@lists.linux.dev>; Mon, 14 Dec 2026 08:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4546D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=q90dumUf
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=b319W1syEu7s6DUlYq5iYIJ8GRnDCI6mEIBj/0qr+t8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797238689; v=1; x=1797843489;
 b=q90dumUfmjvWOMuH71X/QABAdUh7TJtTzY5gEevg+1zsZVXBuGjnHVmGRm93Fq89FNVX9BSd
 16YGYcQCpK9KgoVam075Qie6Bh7zRG+U58C/8N9cOWZrcBr6yHqEOmwXfBAeIwVIhD6HtrfsoHh
 qOma3W6NMSwZF6nI+tEuoyYo=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id a27c936173ca0750;
	Mon, 14 Dec 2026 08:58:09 +0000
X-Mizu-Trace-ID: a27c936173ca0750
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Steven Price <steven.price@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>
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
Subject: Re: [PATCH v7 11/11] KVM: arm64: CCA: Add Realm stage-2 MMU operations
Date: Mon, 14 Dec 2026 08:58:07 +0000
Message-ID: <20261214085807.3421539-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210110722.31693-12-steven.price@arm.com>
References: <20261210110722.31693-1-steven.price@arm.com> <20261210110722.31693-12-steven.price@arm.com>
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

Hi Steven, Suzuki,

On Thu, 10 Dec 2026 11:07:21 +0000, Steven Price <steven.price@arm.com> wrote:
[...]
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
[...]
> @@ -2753,6 +2786,10 @@ int kvm_handle_guest_abort(struct kvm_vcpu *vcpu)
>  	VM_BUG_ON(ipa >= kvm_phys_size(mmu));
>
>  	if (esr_fsc_is_access_flag_fault(esr)) {
> +		if (WARN_ON_ONCE(kvm_vm_is_realm(kvm))) {
> +			ret = -EINVAL;
> +			goto out_unlock;
> +		}
>  		handle_access_fault(vcpu, fault_ipa);
>  		ret = 1;
>  		goto out_unlock;

Could you check kvm_vm_is_protected(kvm) here instead? Protected guests
in pKVM don't take stage-2 access-flag faults either, and
pkvm_pgtable_stage2_mkyoung() only warns while kvm_handle_guest_abort()
still returns 1.

Cheers,
/fuad
