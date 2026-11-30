Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796072567;
	b=yztRFHDHaqY4nVZh/jT+rmvU8et5opXVzwn+nmmDoqeQkoRCPkpDm1L6yhN3/Von9rAU
	 QHIovVPO/WbKh+whlsdj8Ipszkhupdk3yFEWRdebrH3dZsG/IEcjE3SQyIT+JLw0B3rau
	 LkqZGuc2HFBqwXDym4sTiXSFoAc21MZf7ld1l3PBdzhQjakSnw7aXBLiFrUvM8PPdlJ34
	 qdy/6oOq0dJgBwbPIQctvRk/pGKkWqilOQb8zfLNAnAv/z930l/zejPkXTR8mwbSEyCbr
	 tuDDNs3AFU0firoB/V9SZueDN+xi00N7pHbXWL3vSSrR5mXnsD7hLggPBIefWLs4ZHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796072567;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=w7mEAJ8nDKZIh8vM6XZrklooQTHc1ZYf6+wl4zh8S7I=;
	b=fyrlOpk/jaFRFDkVOx1FPYO5AxUEgHt7XtSMVejNUTd6iKO//9KLQoicVv79AD2nEJQZ
	 9qIG253CCXyGQVseKIXj9SlMJ+huimdbzWHg+KCJfW6uq8CM6/lvjlYjdKAVB5SXoHflo
	 8V7cKdcCohJ+maNUJpTsKEWPs8ElqHyqrCBGv+WvY/q5pkRCEvK8m2CB4gy6lMQ2Jx45f
	 wI5PpN30wEGWCPKiL7zzOMeqfG+auoQSppv3FhI9r1gfbWxFiwZ3h72SV/PGP7pNeslAM
	 3CVI7XlP7vqoZeOAJtDtZo8H94CM0tWk2HZo77TsBRqfM4GtnTo3pDFf59BB8LiP6yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L+5ZDc+l;
	arc=none smtp.remote-ip=95.215.58.69
Received: from mta1.migadu.com (out-69.mta1.migadu.com [95.215.58.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C617606A31A
	for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 21:02:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C617606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L+5ZDc+l
X-Envelope-To: kvmarm@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=v/eJUdGEO2QzYE27pJQVakBhmhmf/ap0E9kseKEVpQQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796072564; v=1; x=1796677364;
 b=L+5ZDc+lipWEsC9PR09KDITjom7XMkKbrmpSTuZbPreFi6D81uo3RLwAlyBEZ4ywV8N/DB4j
 oYur+ykncIwb4to83/eYVbRsR2BmK2GeqGVv1/qYKzLYrQqKpyzYjREXEH+bTA5IwGZv0l9CSs4
 LZ8cyMiEpvMymalTizUngpXg=
X-Envelope-To: kvmarm@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id a888e7dd72e53f00;
	Mon, 30 Nov 2026 21:02:44 +0000
X-Mizu-Trace-ID: a888e7dd72e53f00
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c344fc3e3aso16049e87.0
        for <kvmarm@lists.linux.dev>; Mon, 30 Nov 2026 13:02:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHZYkwT4XluR/IYxRUGVq+DebFkVin/3LACoummbkUyvifBHHmqtz1Om5lUdC9mNpmgyNU7aWI=@lists.linux.dev
X-Gm-Message-State: APuU4Z+zMoxswEOd4vgz7iGyy1GmJGf2QWtocnyOvv3MCTnzaGc5fzX2
	2VKdEout2gj7siXBYKBDb2bU2TrXDha3BHXtVzr91CO3r3BiOtZ48FDf+KvzlqO/rYCxS5v10bw
	tQvvZ3uH5u4V0vfdfczz5wAz1ahzex3RurEhIg/5I
X-Received: by 2002:a05:6512:32c8:b0:5bf:b994:6598 with SMTP id
 2adb3069b0e04-5c21a1ebb99mr1201097e87.6.1796072562033; Mon, 30 Nov 2026
 13:02:42 -0800 (PST)
X-Mailing-List: kvmarm@lists.linux.dev
List-Id: <kvmarm.lists.linux.dev>
List-Post: <mailto:kvmarm@lists.linux.dev>
List-Help: <mailto:kvmarm+help@lists.linux.dev>
List-Subscribe: <mailto:kvmarm+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:kvmarm+unsubscribe@lists.linux.dev>
List-Owner: <mailto:kvmarm+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130155710.2371874-1-vdonnefort@google.com> <20261130155710.2371874-26-vdonnefort@google.com>
In-Reply-To: <20261130155710.2371874-26-vdonnefort@google.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 30 Nov 2026 21:01:00 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwnn+KoZ71UO9ZVRDfNyB8G+2AHupUSRK=kj6YOhJTqXQ@mail.gmail.com>
X-Gm-Features: Aa3M54rhEwIAigGK1tXPSwufVuVy2Z1FE2bxxBmm6xZshFcrEyaeFPKw_pNWFr4
Message-ID: <CA+EHjTwnn+KoZ71UO9ZVRDfNyB8G+2AHupUSRK=kj6YOhJTqXQ@mail.gmail.com>
Subject: Re: [PATCH v5 25/25] KVM: arm64: Stage-2 huge mappings for protected VMs
To: Vincent Donnefort <vdonnefort@google.com>
Cc: maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, joey.gouly@arm.com, 
	seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, 
	catalin.marinas@arm.com, will@kernel.org, kernel-team@android.com, 
	qperret@google.com, weilin.chang@arm.com
Content-Type: text/plain; charset="UTF-8"

Hi Vincent,

On Mon, 30 Nov 2026 15:57:09 +0000, Vincent Donnefort
<vdonnefort@google.com> wrote:
[...]
> diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
[...]
> +static int protected_pkvm_mem_abort(const struct kvm_s2_fault_desc *s2fd)
> +{
[...]
> +        size = s2vi.vma_pagesize;
> +
> +        ret = account_locked_vm(mm, size / PAGE_SIZE, true);
> +        if (ret)
> +                goto unpin;

I'm not sure about Sashiko's report on the locked_vm accounting here
[1], worth fixing?

Cheers,
/fuad

[1] https://lore.kernel.org/all/sashiko-outbox-241597@kernel.org/
